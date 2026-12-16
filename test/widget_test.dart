import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/app.dart';
import 'package:notice_101/core/utils/time_ago.dart';
import 'package:notice_101/core/widgets/app_menu_button.dart';
import 'package:notice_101/features/notices/data/providers/notices_data_providers.dart';
import 'package:notice_101/features/notices/presentation/views/screens/notices_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'features/notices/fake_notices_repository.dart';

void main() {
  late FakeNoticesRepository repository;

  setUp(() async {
    // Translation files cached by an earlier test never finish loading here.
    rootBundle.clear();
    SharedPreferences.setMockInitialValues({});
    EasyLocalization.logger.enableBuildModes = [];
    await EasyLocalization.ensureInitialized();
    repository = FakeNoticesRepository([
      notice('a'),
      notice('b'),
      notice('c', isRead: true, link: 'https://example.com/file.pdf'),
    ]);
  });

  Future<void> pumpApp(WidgetTester tester) async {
    // A narrow phone, so a header that does not fit fails the test.
    tester.view
      ..physicalSize = const Size(360, 740)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    // Translation files load through real async IO, so let it run outside
    // the fake test clock, then settle the frames.
    await tester.runAsync(() async {
      await tester.pumpWidget(
        bootstrapApp(
          overrides: [noticesRepositoryProvider.overrideWithValue(repository)],
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 100));
    });
    await tester.pumpAndSettle();
  }

  Future<void> switchToBangla(WidgetTester tester) async {
    await tester.tap(find.byType(AppMenuButton));
    await tester.pumpAndSettle();
    await tester.tap(find.text('বাংলা'));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('shows the notices, with unread ones marked', (tester) async {
    await pumpApp(tester);

    expect(find.text('Notices'), findsOneWidget);
    expect(find.text('Title a'), findsOneWidget);
    expect(find.text('New'), findsNWidgets(2));
    expect(find.text('2'), findsOneWidget);
  });

  testWidgets('switching to Bangla translates text and digits', (tester) async {
    await pumpApp(tester);
    await switchToBangla(tester);

    expect(find.text('নোটিশ'), findsOneWidget);
    expect(find.text('শিরোনাম a'), findsOneWidget);
    expect(find.text('২'), findsOneWidget);
  });

  testWidgets('uses the dark theme when the system is dark', (tester) async {
    tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
    addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);

    await pumpApp(tester);

    final context = tester.element(find.text('Notices'));
    expect(Theme.of(context).brightness, Brightness.dark);
  });

  testWidgets('a failed save rolls back and RETRY saves it', (tester) async {
    repository.failSaves = true;
    await pumpApp(tester);

    await tester.tap(find.text('Title a'));
    await tester.pumpAndSettle();
    expect(find.text('Body a'), findsOneWidget);
    expect(find.text('New'), findsOneWidget);

    repository.gate.complete();
    await tester.pumpAndSettle();
    expect(find.text('New'), findsNWidgets(2));
    expect(find.text("Couldn't mark as read"), findsOneWidget);

    repository.failSaves = false;
    await tester.tap(find.text('RETRY'));
    await tester.pumpAndSettle();
    expect(find.text('New'), findsOneWidget);
  });

  testWidgets('swiping marks read or unread, and UNDO reverts it', (
    tester,
  ) async {
    repository.gate.complete();
    await pumpApp(tester);

    await tester.drag(find.text('Title a'), const Offset(-300, 0));
    await tester.pumpAndSettle();
    expect(find.text('New'), findsOneWidget);
    expect(find.text('Marked as read'), findsOneWidget);
    expect(find.text('Body a'), findsNothing);

    await tester.tap(find.text('UNDO'));
    await tester.pumpAndSettle();
    expect(find.text('New'), findsNWidgets(2));

    await tester.drag(find.text('Title c'), const Offset(-300, 0));
    await tester.pumpAndSettle();
    expect(find.text('New'), findsNWidgets(3));
    expect(find.text('Marked as unread'), findsOneWidget);
  });

  testWidgets('only a notice with a link has an attachment chip', (
    tester,
  ) async {
    await pumpApp(tester);

    expect(find.text('Attachment'), findsOneWidget);
  });

  testWidgets('a failed load shows Retry, which loads the list', (
    tester,
  ) async {
    repository.failLoads = true;
    await pumpApp(tester);
    expect(find.text("Couldn't load notices"), findsOneWidget);
    expect(find.text('Mark all read'), findsNothing);

    repository.failLoads = false;
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();
    expect(find.text('Title a'), findsOneWidget);
  });

  testWidgets('Unread is "all caught up" after Mark all read', (tester) async {
    await pumpApp(tester);

    await tester.tap(find.text('Mark all read'));
    await tester.tap(find.text('Unread'));
    await tester.pumpAndSettle();

    expect(find.text("You're all caught up"), findsOneWidget);
  });

  testWidgets('an empty board shows "No notices yet"', (tester) async {
    repository = FakeNoticesRepository([]);
    await pumpApp(tester);

    expect(find.text('No notices yet'), findsOneWidget);
    expect(find.byType(ChoiceChip), findsNothing);
  });

  testWidgets('relative times, in both languages', (tester) async {
    await pumpApp(tester);
    // Tuesday.
    final now = DateTime(2026, 12, 15, 12);
    String ago(Duration duration) => timeAgo(
      tester.element(find.byType(NoticesScreen)),
      now.subtract(duration),
      now: now,
    );

    expect(ago(const Duration(seconds: 59)), 'Just now');
    expect(ago(const Duration(minutes: 59)), '59 min ago');
    expect(ago(const Duration(hours: 12)), '12 h ago');
    expect(ago(const Duration(hours: 13)), 'Yesterday');
    expect(ago(const Duration(days: 6)), 'Wed');
    expect(ago(const Duration(days: 7)), '8 Dec');

    await switchToBangla(tester);
    expect(ago(const Duration(hours: 2)), '২ ঘণ্টা আগে');
  });
}
