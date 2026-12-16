import 'dart:developer';

import 'package:dio/dio.dart';

import '../../../../core/errors/app_exception.dart';
import '../../domain/entities/notice.dart';
import '../../domain/repositories/notices_repository.dart';
import '../sources/notices_local_source.dart';
import '../sources/notices_remote_source.dart';

class NoticesRepositoryImpl implements NoticesRepository {
  NoticesRepositoryImpl(this._remote, this._local);

  final NoticesRemoteSource _remote;
  final NoticesLocalSource _local;

  /// IDs from the last successful load, so [markAllRead] can save them
  /// locally without another fetch.
  Set<String> _knownIds = {};

  @override
  Future<List<Notice>> getNotices() => _guard(() async {
    final response = await _remote.fetchNotices();
    final flags = await _local.readFlags();

    final notices = [
      for (final dto in response.notices)
        dto.toEntity().copyWith(isRead: flags[dto.id] ?? dto.isRead),
    ]..sort((a, b) => b.publishedAt.compareTo(a.publishedAt));

    _knownIds = {for (final n in notices) n.id};
    return notices;
  });

  /// Server first, then device: if the server fails nothing is saved, so
  /// the caller's rollback matches the real state.
  @override
  Future<void> markRead(String id) => _guard(() async {
    await _remote.markRead(id);
    await _local.saveFlags([id], isRead: true);
  });

  @override
  Future<void> markUnread(String id) => _guard(() async {
    await _remote.markUnread(id);
    await _local.saveFlags([id], isRead: false);
  });

  @override
  Future<void> markAllRead() => _guard(() async {
    await _remote.markAllRead();
    await _local.saveFlags(_knownIds, isRead: true);
  });

  /// Turns every error into an [AppException], so no raw error can reach
  /// the UI.
  Future<T> _guard<T>(Future<T> Function() body) async {
    try {
      return await body();
    } on AppException {
      rethrow;
    } on DioException catch (e) {
      throw switch (e.type) {
        DioExceptionType.connectionError ||
        DioExceptionType.connectionTimeout ||
        DioExceptionType.sendTimeout ||
        DioExceptionType.receiveTimeout => const NetworkException(),
        DioExceptionType.badResponse => const ServerException(),
        _ => const UnknownException(),
      };
    } catch (e, stack) {
      log('Unexpected notices error', error: e, stackTrace: stack);
      throw const UnknownException();
    }
  }
}
