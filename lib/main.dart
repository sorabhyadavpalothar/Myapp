import 'package:flutter/material.dart';
import 'screens/unauth/login_screen.dart';
import 'screens/unauth/signup_screen.dart';
import 'screens/unauth/forget_password_screen.dart';
import 'screens/unauth/otp_verification_screen.dart';
import 'screens/auth/home/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sign In Sample',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xff01C8CC)),
        useMaterial3: true,
      ),

      // 👇 Default route (first screen)
      initialRoute: '/login',

      // 👇 Define all routes here
      routes: {
        // unauthorised route
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignupScreen(),
        '/forget_password': (context) => const ForgetPasswordScreen(),
        '/otp_verification': (context) => const OtpVerificationScreen(),
        
        // authorised route
        '/home': (context) => const HomeScreen(),
      },
    );
  }
}