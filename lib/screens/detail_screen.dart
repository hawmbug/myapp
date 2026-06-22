import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

class DetailScreen extends StatelessWidget {

  final String name;
  final String image;
  final String price;

  const DetailScreen({
    super.key,
    required this.name,
    required this.image,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xffFFF5F7),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,

        iconTheme: const IconThemeData(
          color: Color(0xffD63384),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Center(
              child: Hero(

                tag: image,

                child: Image.asset(
                  image,
                  height: 280,
                )
                    .animate(
                  onPlay: (controller)
                  => controller.repeat(),
                )
                    .moveY(
                  begin: -6,
                  end: 6,
                  duration: 2.seconds,
                ),
              ),
            ),

            const SizedBox(height: 30),

            Text(
              name,
              style: GoogleFonts.playfairDisplay(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: const Color(0xffD63384),
              ),
            ),

            const SizedBox(height: 10),

            Text(
              price,
              style: GoogleFonts.poppins(
                fontSize: 22,
                fontWeight: FontWeight.w600,
                color: Colors.pink,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              "Brightening skincare with soft hydration for glowing and healthy skin. Perfect for daily skincare routine with aesthetic Korean beauty vibes ✨",
              style: GoogleFonts.poppins(
                fontSize: 15,
                color: Colors.black54,
                height: 1.7,
              ),
            ),

            const Spacer(),

            ElevatedButton(

              style: ElevatedButton.styleFrom(

                backgroundColor: const Color(0xffF06292),

                minimumSize: const Size(
                  double.infinity,
                  60,
                ),

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),

              onPressed: () {},

              child: Text(
                "Add To Cart",
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}