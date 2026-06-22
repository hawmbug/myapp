import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomTextField extends StatelessWidget {

  final String hint;
  final TextEditingController controller;
  final bool obscure;

  const CustomTextField({

    super.key,
    required this.hint,
    required this.controller,
    this.obscure = false,

  });

  @override
  Widget build(BuildContext context) {

    return TextField(

      controller: controller,
      obscureText: obscure,

      style: GoogleFonts.poppins(),

      decoration: InputDecoration(

        hintText: hint,

        hintStyle: GoogleFonts.poppins(),

        filled: true,
        fillColor: Colors.white,

        border: OutlineInputBorder(

          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide.none,

        ),
      ),
    );
  }
}