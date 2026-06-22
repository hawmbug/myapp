import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'screens/splash_screen.dart';

void main() {
  runApp(const KanolaApp());
}

class KanolaApp extends StatelessWidget {
  const KanolaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'KANOLA Skincare',

      theme: ThemeData(
        useMaterial3: true,

        scaffoldBackgroundColor: const Color(0xffFFF5F7),

        primaryColor: const Color(0xffF06292),

        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xffF06292),
        ),

        // ================= APPBAR =================

        appBarTheme: AppBarTheme(
          backgroundColor: Colors.transparent,
          scrolledUnderElevation: 0,

          centerTitle: false,

          iconTheme: const IconThemeData(
            color: Color(0xffD63384),
          ),

          titleTextStyle: GoogleFonts.playfairDisplay(
            color: const Color(0xffD63384),
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),

        // ================= TEXT =================

        textTheme: TextTheme(
          headlineLarge: GoogleFonts.playfairDisplay(
            fontSize: 34,
            fontWeight: FontWeight.bold,
            color: const Color(0xffD63384),
          ),

          headlineMedium: GoogleFonts.playfairDisplay(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: const Color(0xffD63384),
          ),

          bodyLarge: GoogleFonts.poppins(
            fontSize: 16,
            color: Colors.black87,
          ),

          bodyMedium: GoogleFonts.poppins(
            fontSize: 14,
            color: Colors.black54,
          ),
        ),

        // ================= INPUT =================

        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,

          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 18,
          ),

          hintStyle: GoogleFonts.poppins(
            color: Colors.grey,
          ),

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide.none,
          ),

          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide.none,
          ),

          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: const BorderSide(
              color: Color(0xffF06292),
              width: 1.5,
            ),
          ),
        ),

        // ================= BUTTON =================

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xffF06292),

            foregroundColor: Colors.white,

            minimumSize: const Size(
              double.infinity,
              55,
            ),

            elevation: 0,

            textStyle: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),

            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
          ),
        ),

        // ================= CARD =================

        cardTheme: CardThemeData(
          color: Colors.white,

          elevation: 3,

          shadowColor: Colors.pink.shade100,

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
        ),
      ),

      home: const SplashScreen(),
    );
  }
}