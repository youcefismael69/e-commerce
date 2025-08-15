import 'package:flutter/material.dart';
import 'package:fourth_app/login_screen.dart';
import 'splash_screen.dart';
import 'home_screen.dart';
import 'cart_screen.dart';
import 'profile_screen.dart';
import 'navigation_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
routes: {
  '/home': (context) => HomeScreen(),
  '/cart': (context) => const CartScreen(),
  '/profile': (context) => const ProfileScreen(),
  '/navigation': (context) => const NavigationScreen(),
  '/login': (context) => const LoginScreen(),
},


      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}


