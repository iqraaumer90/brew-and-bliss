import 'package:flutter/material.dart';
import 'package:animation_of_upload_screen/coffee_cafe.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Brew & Bliss',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: const Color(0xFFFFFDF9),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6F4E37),
          primary: const Color(0xFF6F4E37),
          secondary: const Color(0xFFA66A43),
          surface: const Color(0xFFFFFDF9),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF3B241B),
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: false,
        ),
      ),
      home: const CoffeeCafe(),
    );
  }
}
