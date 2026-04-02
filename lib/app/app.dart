import 'package:flutter/material.dart';
import '../config/theme.dart';
import 'routes.dart';
import '../screens/splash_screen.dart';

class AarvikApp extends StatelessWidget {
  const AarvikApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aarvik',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: AppRoutes.splash,
      onGenerateRoute: AppRoutes.generateRoute,
      home: const SplashScreen(),
    );
  }
}