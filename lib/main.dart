import 'package:actividad4/core/app_routes.dart';
import 'package:flutter/material.dart';
import 'core/routes.dart'; // Impo

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Actividad 4',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: Routes.splash,
      routes: appRoutes,
    );
  }
}
