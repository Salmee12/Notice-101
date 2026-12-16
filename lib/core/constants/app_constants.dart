import 'package:flutter/widgets.dart';

/// App-wide configuration values.
abstract final class AppConstants {
  // Localization.
  static const String translationsPath = 'assets/translations';
  static const Locale english = Locale('en');
  static const Locale bangla = Locale('bn');
  static const List<Locale> supportedLocales = [english, bangla];
  static const Locale fallbackLocale = english;

  // Mock API.
  static const String mockNoticesAsset = 'assets/mock/notices.json';
  static const String mockBaseUrl = 'https://mock.notice101.local';

  /// The brief asks for 5 s on loads so the skeleton is clearly visible.
  static const Duration mockLoadDelay = Duration(seconds: 5);

  /// Saves answer faster (the brief's Mock API section says ~0.5 s), so
  /// optimistic updates and rollbacks are quick to demo.
  static const Duration mockSaveDelay = Duration(milliseconds: 500);

  // Local storage.
  static const String readNoticeIdsKey = 'read_notice_ids';
  static const String unreadNoticeIdsKey = 'unread_notice_ids';
}
