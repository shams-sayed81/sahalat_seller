import 'package:go_router/go_router.dart';

import 'package:sahalat/features/auth/presentation/screens/login_screen.dart';
import 'package:sahalat/features/auth/presentation/screens/home_screen_mock.dart';

import '../../features/admin_dashboard/presentation/pages/admin_dashboard.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: AdminModulesApp.routeName


    ,
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomeScreenMock(),
      ),

      GoRoute(
        path: AdminModulesApp.routeName,
        builder: (context, state) => const AdminModulesApp(),
      ),
    ],
  );
}
