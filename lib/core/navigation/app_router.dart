import 'package:go_router/go_router.dart';
import 'package:dashboard_pad/core/widgets/main_scaffold.dart';
import 'package:dashboard_pad/features/auth/presentation/pages/login_page.dart';
import 'package:dashboard_pad/features/dashboard/presentation/pages/districts_page.dart';
import 'package:dashboard_pad/features/dashboard/presentation/pages/district_detail_page.dart';
import 'package:dashboard_pad/features/operational/presentation/pages/activity_detail_page.dart';
import 'package:dashboard_pad/features/notifications/presentation/pages/notifications_page.dart';

final appRouter = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginPage(),
    ),
    GoRoute(
      path: '/',
      builder: (context, state) => const MainScaffold(initialIndex: 0),
    ),
    GoRoute(
      path: '/operational',
      builder: (context, state) => const MainScaffold(initialIndex: 1),
    ),
    GoRoute(
      path: '/simulation',
      builder: (context, state) => const MainScaffold(initialIndex: 2),
    ),
    GoRoute(
      path: '/profile',
      builder: (context, state) => const MainScaffold(initialIndex: 3),
    ),
    GoRoute(
      path: '/districts',
      builder: (context, state) => const DistrictsPage(),
    ),
    GoRoute(
      path: '/district/:id',
      builder: (context, state) {
        final id = int.tryParse(state.pathParameters['id'] ?? '1') ?? 1;
        return DistrictDetailPage(districtId: id);
      },
    ),
    GoRoute(
      path: '/activity/:id',
      builder: (context, state) {
        final id = int.tryParse(state.pathParameters['id'] ?? '1') ?? 1;
        return ActivityDetailPage(activityId: id);
      },
    ),
    GoRoute(
      path: '/notifications',
      builder: (context, state) => const NotificationsPage(),
    ),
  ],
);
