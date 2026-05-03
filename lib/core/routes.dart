import 'package:actividad4/screens/detail_screen.dart';
import 'package:actividad4/screens/home_screen.dart';
import 'package:actividad4/screens/login_screen.dart';
import 'package:actividad4/screens/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  static GoRouter getAppRoutes() {
    return GoRouter(
      initialLocation: '/splash',
      routes: [
        GoRoute(
          path: '/splash',
          builder: (context, state) => const SplashScreen(),
        ),
        GoRoute(path: '/', builder: (context, state) => const LoginScreen()),
        GoRoute(path: '/home', builder: (context, state) => const HomeScreen()),
        GoRoute(
          path: '/detail/:cityName',
          builder: (context, state) {
            final cityName = state.pathParameters['cityName']!;
            return DetailScreen(cityName: cityName);
          },
        ),
      ],
    );
  }
}
