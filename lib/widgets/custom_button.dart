import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomButton extends StatelessWidget {

  final String title;
  final VoidCallback onPressed;

  const CustomButton({

    super.key,
    required this.title,
    required this.onPressed,

  });

  @override
  Widget build(BuildContext context) {

    return ElevatedButton(

      style: ElevatedButton.styleFrom(

        backgroundColor: const Color(0xffF06292),

        minimumSize: const Size(
          double.infinity,
          55,
        ),

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
      ),

      onPressed: onPressed,

      child: Text(

        title,

        style: GoogleFonts.poppins(

          color: Colors.white,
          fontWeight: FontWeight.w600,
          fontSize: 16,

        ),
      ),
    );
  }
}