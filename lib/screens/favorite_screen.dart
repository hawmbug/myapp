import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xffFFF5F7),

      appBar: AppBar(

        backgroundColor: Colors.transparent,
        elevation: 0,

        title: Text(
          "Favorites 💖",
          style: GoogleFonts.playfairDisplay(
            color: const Color(0xffD63384),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Center(

        child: Text(
          "No Favorite Yet 🌸",
          style: GoogleFonts.poppins(
            fontSize: 18,
            color: Colors.pink,
          ),
        ),
      ),
    );
  }
}