import 'package:flutter/material.dart';
import 'package:shoes_app/features/authentication/presentation/screens/forgot_password_screen.dart';
import 'package:shoes_app/features/authentication/presentation/screens/signin_screen.dart';
import 'package:shoes_app/features/authentication/presentation/screens/signup_screen.dart';
import 'package:shoes_app/features/details/screens/details_screen.dart';
import 'package:shoes_app/features/favorite/screens/favourite_screen.dart';
import 'package:shoes_app/features/home/screens/home_screen.dart';
import 'package:shoes_app/features/home/screens/main_navigation_screen.dart';
import 'package:shoes_app/features/onboardings/presentation/screens/onboarding_screen.dart';
import 'package:shoes_app/features/splash/presentation/screens/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF3E7BFA), // <-- change ONE value to re-theme entire app
          primary: const Color(0xFF3E7BFA),
          secondary: const Color(0xFF3E7BFA),
        ),
      ),
      title: 'Shoe App',
      home: MainNavigationScreen(),
    );
  }
}
