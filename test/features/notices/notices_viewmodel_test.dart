import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/features/notices/data/providers/notices_data_providers.dart';
import 'package:notice_101/features/notices/domain/entities/notice_category.dart';
import 'package:notice_101/features/notices/presentation/providers/notices_providers.dart';
import 'package:notice_101/features/notices/presentation/viewmodels/notice_filter_viewmodel.dart';
import 'package:notice_101/features/notices/presentation/viewmodels/notices_viewmodel.dart';

import 'fake_notices_repository.dart';

void main() {
  late FakeNoticesRepository repository;
  late ProviderContainer container;

  NoticesViewModel viewModel() =>
      container.read(noticesViewModelProvider.notifier);

  bool isRead(String id) => container
      .read(noticesViewModelProvider)
      .requireValue
      .notices
      .firstWhere((n) => n.id == id)
      .isRead;

  setUp(() async {
    repository = FakeNoticesRepository([
      notice('a'),
      notice('b'),
      notice('c', isRead: true, category: NoticeCategory.exams),
    ]);
    container = ProviderContainer.test(
      overrides: [noticesRepositoryProvider.overrideWithValue(repository)],
      retry: (retryCount, error) => null,
    );
    // Keep the auto-dispose providers alive, as the screen would.
    container.listen(noticesViewModelProvider, (_, _) {});
    container.listen(unreadCountProvider, (_, _) {});
    container.listen(visibleNoticesProvider, (_, _) {});
    await container.read(noticesViewModelProvider.future);
  });

  test('opening a notice marks it read and lowers the badge at once', () async {
    expect(container.read(unreadCountProvider), 2);

    final save = viewModel().toggle('a');

    // Before the save finishes.
    expect(isRead('a'), isTrue);
    expect(container.read(unreadCountProvider), 1);
    expect(
      container.read(noticesViewModelProvider).requireValue.expandedId,
      'a',
    );

    repository.gate.complete();
    await save;
    expect(isRead('a'), isTrue);
  });

  test('a failed save rolls back and reports a failure', () async {
    repository
      ..failSaves = true
      ..gate.complete();

    await viewModel().markRead('a');

    final state = container.read(noticesViewModelProvider).requireValue;
    expect(isRead('a'), isFalse);
    expect(container.read(unreadCountProvider), 2);
    expect(state.lastFailure?.noticeId, 'a');
    expect(state.savingIds, isEmpty);
  });

  test('two failures in a row are both reported', () async {
    repository
      ..failSaves = true
      ..gate.complete();

    await viewModel().markRead('a');
    final first = container.read(noticesViewModelProvider).requireValue;
    await viewModel().markRead('a');
    final second = container.read(noticesViewModelProvider).requireValue;

    expect(identical(first.lastFailure, second.lastFailure), isFalse);
  });

  test('a double tap sends only one save', () async {
    final first = viewModel().markRead('a');
    final second = viewModel().markRead('a');

    repository.gate.complete();
    await Future.wait([first, second]);

    expect(repository.saveCalls, 1);
  });

  test('mark all read is optimistic and rolls back on failure', () async {
    repository.failSaves = true;

    final save = viewModel().markAllRead();
    expect(container.read(unreadCountProvider), 0);

    // A second tap while saving is ignored.
    await viewModel().markAllRead();
    expect(repository.saveCalls, 1);

    repository.gate.complete();
    await save;

    final state = container.read(noticesViewModelProvider).requireValue;
    expect(container.read(unreadCountProvider), 2);
    expect(isRead('c'), isTrue, reason: 'was already read before');
    expect(state.lastFailure?.isMarkAll, isTrue);
    expect(state.isMarkingAll, isFalse);
  });

  for (final allFirst in [false, true]) {
    test('mark all read wins over a failed single save '
        '(mark all finishes ${allFirst ? 'first' : 'last'})', () async {
      final single = viewModel().markRead('a');
      final singleGate = repository.gate;
      repository.gate = Completer<void>();
      final all = viewModel().markAllRead();

      Future<void> failSingle() {
        repository.failSaves = true;
        singleGate.complete();
        return single;
      }

      Future<void> finishAll() {
        repository.failSaves = false;
        repository.gate.complete();
        return all;
      }

      if (allFirst) {
        await finishAll();
        await failSingle();
      } else {
        await failSingle();
        await finishAll();
      }

      expect(container.read(unreadCountProvider), 0);
    });
  }

  test('a refresh during a save keeps the notice read and open', () async {
    final save = viewModel().toggle('a');

    // The fake server still answers with "a" unread.
    await viewModel().refresh();

    expect(isRead('a'), isTrue);
    expect(isRead('b'), isFalse);
    expect(
      container.read(noticesViewModelProvider).requireValue.expandedId,
      'a',
    );

    repository
      ..failSaves = true
      ..gate.complete();
    await save;
    expect(isRead('a'), isFalse, reason: 'the save still rolls back');
  });

  test('mark unread is optimistic, kept by a refresh, rolled back', () async {
    final save = viewModel().markUnread('c');
    expect(isRead('c'), isFalse);

    // The fake server still answers with "c" read.
    await viewModel().refresh();
    expect(isRead('c'), isFalse);

    repository
      ..failSaves = true
      ..gate.complete();
    expect(await save, isFalse);

    final failure = container
        .read(noticesViewModelProvider)
        .requireValue
        .lastFailure;
    expect(isRead('c'), isTrue);
    expect(failure?.isRead, isFalse, reason: 'Retry must mark it unread');
  });

  test('mark unread is ignored while mark all read is saving', () async {
    final all = viewModel().markAllRead();

    expect(await viewModel().markUnread('a'), isFalse);

    repository.gate.complete();
    await all;
    expect(repository.saveCalls, 1);
    expect(isRead('a'), isTrue);
  });

  test('filters: unread keeps the opened card, categories match', () async {
    final filter = container.read(noticeFilterViewModelProvider.notifier);

    filter.select(NoticeFilter.unread);
    final save = viewModel().toggle('a');
    expect(container.read(visibleNoticesProvider).map((n) => n.id), ['a', 'b']);

    repository.gate.complete();
    await save;
    await viewModel().toggle('a'); // close it
    expect(container.read(visibleNoticesProvider).map((n) => n.id), ['b']);

    filter.select(NoticeFilter.exams);
    expect(container.read(visibleNoticesProvider).map((n) => n.id), ['c']);
  });

  test('a notice opened under All does not show under Unread', () async {
    repository.gate.complete();
    await viewModel().toggle('a');

    container
        .read(noticeFilterViewModelProvider.notifier)
        .select(NoticeFilter.unread);

    expect(container.read(visibleNoticesProvider).map((n) => n.id), ['b']);
  });
}
