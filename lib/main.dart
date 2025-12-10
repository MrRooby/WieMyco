import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'screens/home_screen.dart';

void main() async {
  await dotenv.load(fileName: ".env");
  runApp(const WieMycoApp());
}

class WieMycoApp extends StatelessWidget {
  const WieMycoApp({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = GoogleFonts.latoTextTheme(Theme.of(context).textTheme);

    return MaterialApp(
      title: 'WieMyco',
      theme: ThemeData(
        useMaterial3: true,
        textTheme: textTheme.copyWith(
          displayLarge: GoogleFonts.amaticSc(
            textStyle: textTheme.displayLarge,
            fontSize: 64,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF1B5E20),
          ),
          displayMedium: GoogleFonts.amaticSc(
            textStyle: textTheme.displayMedium,
            fontSize: 52,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF1B5E20),
          ),
          headlineLarge: GoogleFonts.amaticSc(
            textStyle: textTheme.headlineLarge,
            fontSize: 40,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF1B5E20),
          ),
          headlineMedium: GoogleFonts.amaticSc(
            textStyle: textTheme.headlineMedium,
            fontSize: 34,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF1B5E20),
          ),
          titleLarge: GoogleFonts.amaticSc(
            textStyle: textTheme.titleLarge,
            fontSize: 28,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF2E7D32),
          ),
        ),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2E7D32), // Forest Green
          secondary: const Color(0xFF795548), // Brown
          surface: const Color(0xFFF1F8E9), // Light Greenish White
          background: const Color(0xFFF1F8E9),
        ),
        scaffoldBackgroundColor: const Color(0xFFF1F8E9),
        appBarTheme: AppBarTheme(
          backgroundColor: const Color(0xFF2E7D32),
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: GoogleFonts.amaticSc(
            fontSize: 32,
            fontWeight: FontWeight.w700,
            color: Colors.white,
            letterSpacing: 1.5,
          ),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(
              bottom: Radius.circular(20),
            ),
          ),
        ),
        cardTheme: CardThemeData(
          elevation: 4,
          shadowColor: Colors.green.withOpacity(0.2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          color: Colors.white,
          margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF2E7D32),
            foregroundColor: Colors.white,
            textStyle: GoogleFonts.lato(fontWeight: FontWeight.bold),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            elevation: 3,
          ),
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Color(0xFF2E7D32),
          foregroundColor: Colors.white,
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(16)),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF2E7D32), width: 2),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          labelStyle: GoogleFonts.lato(color: Colors.grey[700]),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

