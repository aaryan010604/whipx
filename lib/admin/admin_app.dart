import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:whipx/admin/admin_auth_scope.dart';
import 'package:whipx/admin/screens/admin_dashboard_screen.dart';
import 'package:whipx/admin/screens/admin_login_screen.dart';
import 'package:whipx/admin/screens/studios/all_studios_screen.dart';
import 'package:whipx/admin/screens/studios/pending_studios_screen.dart';
import 'package:whipx/admin/screens/studios/studio_application_screen.dart';
import 'package:whipx/theme/whipx_theme.dart';

class AdminApp extends StatefulWidget {
  const AdminApp({super.key});

  @override
  State<AdminApp> createState() => _AdminAppState();
}

class _AdminAppState extends State<AdminApp> {
  final ValueNotifier<bool> _loggedIn = ValueNotifier(false);
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _router = GoRouter(
      initialLocation: '/admin',
      refreshListenable: _loggedIn,
      redirect: (_, GoRouterState state) {
        final path = state.uri.path;
        if (!_loggedIn.value && path != '/admin/login') return '/admin/login';
        if (path == '/admin' || path == '/admin/') {
          return _loggedIn.value ? '/admin/dashboard' : '/admin/login';
        }
        return null;
      },
      routes: [
        GoRoute(
          path: '/admin',
          builder: (_, __) => const SizedBox.shrink(),
          routes: [
            GoRoute(
              path: 'login',
              builder: (_, __) => const AdminLoginScreen(),
            ),
            GoRoute(
              path: 'dashboard',
              builder: (_, __) => const AdminDashboardScreen(),
            ),
            GoRoute(
              path: 'studios',
              builder: (_, __) => const SizedBox.shrink(),
              routes: [
                GoRoute(
                  path: 'pending',
                  builder: (_, __) => const PendingStudiosScreen(),
                ),
                GoRoute(
                  path: 'all',
                  builder: (_, __) => const AllStudiosScreen(),
                ),
                GoRoute(
                  path: ':id',
                  builder: (_, state) {
                    final id = state.pathParameters['id'] ?? '';
                    return StudioApplicationScreen(studioId: id);
                  },
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  @override
  void dispose() {
    _loggedIn.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AdminAuthScope(
      loggedIn: _loggedIn,
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'Whipx Admin',
        theme: WhipxTheme.dark,
        routerConfig: _router,
      ),
    );
  }
}
