import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/auth/presentation/bloc/auth_state.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import '../../features/weather/presentation/pages/weather_page.dart';

abstract class AppRoutes {
  static const login = '/login';
  static const home = '/home';
  static const settings = '/home/settings';
  static const weather = '/home/weather';
}

GoRouter createRouter(AuthBloc authBloc) => GoRouter(
      initialLocation: AppRoutes.login,
      refreshListenable: GoRouterRefreshStream(authBloc.stream),
      redirect: (context, state) {
        final authState = authBloc.state;
        final isLoginRoute = state.matchedLocation == AppRoutes.login;

        if (authState is AuthAuthenticated && isLoginRoute) return AppRoutes.home;
        if (authState is AuthUnauthenticated && !isLoginRoute) return AppRoutes.login;
        return null;
      },
      routes: [
        GoRoute(path: AppRoutes.login, builder: (_, _) => const LoginPage()),
        GoRoute(
          path: AppRoutes.home,
          builder: (_, _) => const HomePage(),
          routes: [
            GoRoute(path: 'settings', builder: (_, _) => const ProfilePage()),
            GoRoute(path: 'weather', builder: (_, _) => const WeatherPage()),
          ],
        ),
      ],
    );

class GoRouterRefreshStream extends ChangeNotifier {
  late final StreamSubscription<dynamic> _sub;

  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    _sub = stream.listen((_) => notifyListeners());
  }

  @override
  void dispose() {
    _sub.cancel();
    super.dispose();
  }
}
