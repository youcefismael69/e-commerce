import 'dart:async';

import 'package:flutter/material.dart';
import 'package:fourth_app/login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override

void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
    });
  }




  Widget build(BuildContext context) {
    return Material( child: Container(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height,
      decoration: BoxDecoration(color: const Color.fromARGB(255, 231, 144, 4),
        image: DecorationImage(
          image: AssetImage('images/pexels-francesco-ungaro-1671325.jpg'),
          fit: BoxFit.cover,
          opacity: 0.5,
        ),
      ),child: Column( mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.shopping_cart, size: 150,color:const Color.fromARGB(255, 244, 162, 10)),Text('Depi store', style: TextStyle(color: Colors.white, fontSize: 24,fontWeight: FontWeight.bold,fontStyle: FontStyle.italic),)],),
    ),);
  }
}
