import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/core/debug/debug_switch.dart';
import 'package:notice_101/core/errors/app_exception.dart';
import 'package:notice_101/core/network/dio_client.dart';
import 'package:notice_101/core/network/mock_adapter.dart';
import 'package:notice_101/features/notices/data/repositories/notices_repository_impl.dart';
import 'package:notice_101/features/notices/data/sources/notices_local_source.dart';
import 'package:notice_101/features/notices/data/sources/notices_remote_source.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late DebugSwitch debugSwitch;
  late bool online;

  /// A fresh mock server (fresh in-memory flags) over the same device
  /// storage, like the app after a restart.
  NoticesRepositoryImpl buildRepo() => NoticesRepositoryImpl(
    NoticesRemoteSource(
      buildDio(
        MockNoticesAdapter(
          debugSwitch: debugSwitch,
          loadSeed: () => File('assets/mock/notices.json').readAsString(),
          isOnline: () async => online,
          now: () => DateTime(2026, 12, 14, 12),
          loadDelay: Duration.zero,
          saveDelay: Duration.zero,
        ),
      ),
    ),
    NoticesLocalSource(),
  );

  bool isRead(List<Notice> notices, String id) =>
      notices.firstWhere((n) => n.id == id).isRead;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    debugSwitch = DebugSwitch();
    online = true;
  });

  test('loads all 12 notices, newest first', () async {
    final notices = await buildRepo().getNotices();

    expect(notices, hasLength(12));
    expect(notices.where((n) => !n.isRead), hasLength(6));
    for (var i = 1; i < notices.length; i++) {
      expect(
        notices[i - 1].publishedAt.isAfter(notices[i].publishedAt),
        isTrue,
      );
    }
  });

  test('a saved read is returned by the next load', () async {
    final repo = buildRepo();
    await repo.getNotices();

    await repo.markRead('n_001');

    expect(isRead(await repo.getNotices(), 'n_001'), isTrue);
  });

  test('read state survives an app restart', () async {
    final repo = buildRepo();
    await repo.getNotices();
    await repo.markRead('n_001');

    final afterRestart = await buildRepo().getNotices();

    expect(isRead(afterRestart, 'n_001'), isTrue);
  });

  test('unread survives an app restart, even if it started as read', () async {
    final repo = buildRepo();
    expect(isRead(await repo.getNotices(), 'n_002'), isTrue);

    await repo.markUnread('n_002');

    expect(isRead(await repo.getNotices(), 'n_002'), isFalse);
    expect(isRead(await buildRepo().getNotices(), 'n_002'), isFalse);

    await repo.markRead('n_002');
    expect(isRead(await buildRepo().getNotices(), 'n_002'), isTrue);
  });

  test('mark all read survives an app restart', () async {
    final repo = buildRepo();
    await repo.getNotices();

    await repo.markAllRead();

    final afterRestart = await buildRepo().getNotices();
    expect(afterRestart.every((n) => n.isRead), isTrue);
  });

  test('debug switch fails the next save once and saves nothing', () async {
    final repo = buildRepo();
    await repo.getNotices();
    debugSwitch.failNextSave();

    await expectLater(repo.markRead('n_001'), throwsA(isA<ServerException>()));
    expect(isRead(await buildRepo().getNotices(), 'n_001'), isFalse);

    await repo.markRead('n_001');
    expect(isRead(await repo.getNotices(), 'n_001'), isTrue);
  });

  test('debug switch fails the next load once', () async {
    final repo = buildRepo();
    debugSwitch.failNextLoad();

    await expectLater(repo.getNotices(), throwsA(isA<ServerException>()));
    expect(await repo.getNotices(), hasLength(12));
  });

  test('offline gives a network error, not a raw Dio error', () async {
    online = false;

    await expectLater(
      buildRepo().getNotices(),
      throwsA(isA<NetworkException>()),
    );
  });
}
