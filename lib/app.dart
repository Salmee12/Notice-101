import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;

import 'core/constants/app_constants.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';

/// Root widget: theme, localization and routing.
class NoticeApp extends ConsumerWidget {
  const NoticeApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      onGenerateTitle: (context) => context.tr('app.title'),
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      routerConfig: router,
    );
  }
}

/// Wraps [NoticeApp] with localization and Riverpod. Shared by `main` and
/// widget tests so both start the app the same way.
Widget bootstrapApp({List<Override> overrides = const []}) {
  return EasyLocalization(
    supportedLocales: AppConstants.supportedLocales,
    path: AppConstants.translationsPath,
    fallbackLocale: AppConstants.fallbackLocale,
    child: ProviderScope(
      overrides: overrides,
      // Riverpod 3 retries failed providers by default. The brief wants an
      // error state with a manual Retry, so automatic retries are off.
      retry: (retryCount, error) => null,
      child: const NoticeApp(),
    ),
  );
}
