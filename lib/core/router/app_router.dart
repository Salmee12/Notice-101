import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/notices/presentation/views/screens/notices_screen.dart';

part 'app_router.g.dart';

/// Route paths. The brief asks for a single screen, so there is one route;
/// go_router keeps the door open for deep links later.
abstract final class AppRoutes {
  static const String notices = '/';
}

@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  final router = GoRouter(
    initialLocation: AppRoutes.notices,
    routes: [
      GoRoute(
        path: AppRoutes.notices,
        builder: (context, state) => const NoticesScreen(),
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
}
