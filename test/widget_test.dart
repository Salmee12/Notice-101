import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/app.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    EasyLocalization.logger.enableBuildModes = [];
    await EasyLocalization.ensureInitialized();
  });

  Future<void> pumpApp(WidgetTester tester) async {
    // Translation files load through real async IO, so let it run outside
    // the fake test clock, then settle the frames.
    await tester.runAsync(() async {
      await tester.pumpWidget(bootstrapApp());
      await Future<void>.delayed(const Duration(milliseconds: 100));
    });
    await tester.pumpAndSettle();
  }

  testWidgets('app starts on the Notices screen in English', (tester) async {
    await pumpApp(tester);

    expect(find.text('Notices'), findsOneWidget);
    expect(find.text('বাংলা'), findsOneWidget);
  });

  testWidgets('language toggle switches the UI to Bangla', (tester) async {
    await pumpApp(tester);

    await tester.tap(find.text('বাংলা'));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );
    await tester.pumpAndSettle();

    expect(find.text('নোটিশ'), findsOneWidget);
    expect(find.text('English'), findsOneWidget);
  });

  testWidgets('uses the dark theme when the system is dark', (tester) async {
    tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
    addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);

    await pumpApp(tester);

    final context = tester.element(find.text('Notices'));
    expect(Theme.of(context).brightness, Brightness.dark);
  });
}
