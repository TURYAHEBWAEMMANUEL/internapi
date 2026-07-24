import 'package:flutter/material.dart';
import 'constants.dart';
import 'screens/splash_screen.dart'; // Import the new splash screen

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Food Express',
      theme: ThemeData(
        scaffoldBackgroundColor: backgroundLight,
        colorScheme: ColorScheme.fromSeed(seedColor: primaryVibrant),
      ),
      home: const SplashScreen(), // Set SplashScreen as the starting point
    );
  }
}