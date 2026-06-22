import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFFF5F7),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          "Profile 🌸",
          style: GoogleFonts.playfairDisplay(
            color: const Color(0xffD63384),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 30),
          CircleAvatar(
            radius: 60,
            backgroundImage: AssetImage(
              "assets/images/profile.jpg",
            ),
          ),
          const SizedBox(height: 20),
          Text(
            "hamwbug",
            style: GoogleFonts.poppins(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            "adeliafathimah@gmail.com",
            style: GoogleFonts.poppins(
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 40),
          ListTile(
            leading: const Icon(Icons.shopping_bag),
            title: Text(
              "My Orders",
              style: GoogleFonts.poppins(),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.favorite),
            title: Text(
              "Wishlist",
              style: GoogleFonts.poppins(),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.logout),
            title: Text(
              "Logout",
              style: GoogleFonts.poppins(),
            ),
          ),
        ],
      ),
    );
  }
}
