import 'package:go_router/go_router.dart';
import 'package:fieldbook/features/visits/presentation/pages/today_page.dart';
import 'package:fieldbook/features/visits/presentation/pages/log_visit_page.dart';
import 'package:fieldbook/core/routing/splash_page.dart';

final appRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(path: '/splash', builder: (_, _) => const SplashPage()),
    GoRoute(path: '/', builder: (_, _) => const TodayPage()),
    GoRoute(path: '/log', builder: (_, _) => const LogVisitPage()),
  ],
);
