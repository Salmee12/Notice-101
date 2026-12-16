import 'dart:convert';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/services.dart';

import '../constants/app_constants.dart';
import '../debug/debug_switch.dart';

/// A fake notices server that plugs into Dio.
///
/// Endpoints (from the brief):
/// - `GET  /notices`               -> `{ server_time, notices: [...] }`
/// - `GET  /notices?filter=unread` -> same shape, unread only
/// - `POST /notices/{id}/read`     -> `{ id, is_read: true }`
/// - `POST /notices/read-all`      -> `{ updated: <count> }`
///
/// Added for the swipe bonus, which the brief has no endpoint for:
/// - `POST /notices/{id}/unread`   -> `{ id, is_read: false }`
///
/// Read flags live in memory, so the next GET returns what was saved.
/// The seed file stores only a time of day plus `day_offset`; the adapter
/// turns them into full timestamps relative to "now", so the list always
/// shows fresh times like "2 h ago" or "Yesterday".
class MockNoticesAdapter implements HttpClientAdapter {
  MockNoticesAdapter({
    required DebugSwitch debugSwitch,
    Future<String> Function()? loadSeed,
    Future<bool> Function()? isOnline,
    DateTime Function()? now,
    this.loadDelay = AppConstants.mockLoadDelay,
    this.saveDelay = AppConstants.mockSaveDelay,
  }) : _debugSwitch = debugSwitch,
       _loadSeed =
           loadSeed ??
           (() => rootBundle.loadString(AppConstants.mockNoticesAsset)),
       _isOnline = isOnline ?? _deviceIsOnline,
       _now = now ?? DateTime.now;

  final DebugSwitch _debugSwitch;
  final Future<String> Function() _loadSeed;
  final Future<bool> Function() _isOnline;
  final DateTime Function() _now;
  final Duration loadDelay;
  final Duration saveDelay;

  /// The in-memory "database", loaded from the seed file on first use.
  List<Map<String, dynamic>>? _notices;

  static final _markOnePath = RegExp(r'^/notices/([^/]+)/(read|unread)$');

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final isLoad = options.method == 'GET';
    await Future<void>.delayed(isLoad ? loadDelay : saveDelay);

    if (!await _isOnline()) {
      throw DioException.connectionError(
        requestOptions: options,
        reason: 'Device is offline',
      );
    }

    final failOnce = isLoad
        ? _debugSwitch.consumeLoadFailure()
        : _debugSwitch.consumeSaveFailure();
    if (failOnce) return _json({'error': 'debug_failure'}, 500);

    final notices = _notices ??= await _readSeed();
    final path = options.uri.path;

    if (options.method == 'GET' && path == '/notices') {
      final unreadOnly = options.uri.queryParameters['filter'] == 'unread';
      return _json({
        'server_time': _now().toIso8601String(),
        'notices': [
          for (final n in notices)
            if (!unreadOnly || n['is_read'] == false) _toWire(n),
        ],
      });
    }

    if (options.method == 'POST' && path == '/notices/read-all') {
      var updated = 0;
      for (final n in notices) {
        if (n['is_read'] == false) {
          n['is_read'] = true;
          updated++;
        }
      }
      return _json({'updated': updated});
    }

    final match = _markOnePath.firstMatch(path);
    if (options.method == 'POST' && match != null) {
      final id = match.group(1);
      final index = notices.indexWhere((n) => n['id'] == id);
      if (index == -1) return _json({'error': 'not_found'}, 404);
      final isRead = match.group(2) == 'read';
      notices[index]['is_read'] = isRead;
      return _json({'id': id, 'is_read': isRead});
    }

    return _json({'error': 'not_found'}, 404);
  }

  @override
  void close({bool force = false}) {}

  Future<List<Map<String, dynamic>>> _readSeed() async {
    final decoded = jsonDecode(await _loadSeed()) as Map<String, dynamic>;
    return (decoded['notices'] as List).cast<Map<String, dynamic>>();
  }

  /// Seed entry -> API shape: `published_at` becomes a full ISO timestamp
  /// and `day_offset` is dropped.
  Map<String, dynamic> _toWire(Map<String, dynamic> seed) {
    final now = _now();
    final time = (seed['published_at'] as String)
        .split(':')
        .map(int.parse)
        .toList();
    final daysAgo = seed['day_offset'] as int? ?? 0;
    var published = DateTime(
      now.year,
      now.month,
      now.day - daysAgo,
      time[0],
      time[1],
      time[2],
    );
    // A time later than now cannot be "today": move it to the day before.
    if (published.isAfter(now)) {
      published = published.subtract(const Duration(days: 1));
    }
    return {...seed, 'published_at': published.toIso8601String()}
      ..remove('day_offset');
  }

  static ResponseBody _json(Object body, [int status = 200]) {
    return ResponseBody.fromString(
      jsonEncode(body),
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  static Future<bool> _deviceIsOnline() async {
    final results = await Connectivity().checkConnectivity();
    return results.any((r) => r != ConnectivityResult.none);
  }
}
