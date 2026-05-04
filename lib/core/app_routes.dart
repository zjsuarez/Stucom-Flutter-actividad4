import 'package:actividad4/core/routes.dart';
import 'package:actividad4/screens/detail_screen.dart';
import 'package:actividad4/screens/home_screen.dart';
import 'package:actividad4/screens/login_screen.dart';
import 'package:actividad4/screens/splash_screen.dart';
import 'package:flutter/material.dart';

Map<String, Widget Function(BuildContext)> get appRoutes  {

  return {

        Routes.splash: (context) => const SplashScreen(),
        Routes.login: (context) => const LoginScreen(),
        Routes.home: (context) => const HomeScreen(),
        Routes.detail: (context) {
            final cityName = ModalRoute.of(context)!.settings.arguments as String;
            return DetailScreen(cityName: cityName);
          },
  };
  
}