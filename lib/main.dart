import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() => runApp(const TounesGuideApp());

class TounesGuideApp extends StatelessWidget {
  const TounesGuideApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tounes Guide',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
      home: const HomeScreen(),
    );
  }
}