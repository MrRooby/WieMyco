import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const WieMycoApp());
}

class WieMycoApp extends StatelessWidget {
  const WieMycoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WieMyco',
      theme: ThemeData(
        primarySwatch: Colors.green,
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

