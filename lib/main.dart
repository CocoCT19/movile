import 'package:flutter/material.dart';
import 'package:practica_examen_final/screen/splash_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "recipes App",
      home: SplashScreen(),
      theme: ThemeData(
  primaryColor: Colors.deepOrange,
  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.deepOrange,
    centerTitle: true,
    titleTextStyle: TextStyle(
      color: Colors.white,
      fontSize: 20,
      fontWeight: FontWeight.bold,
    ),
  ),
),
    );
  }
}
