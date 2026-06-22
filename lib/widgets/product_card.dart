import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

import '../screens/detail_screen.dart';

class ProductCard extends StatelessWidget {

  final String name;
  final String image;
  final String price;

  const ProductCard({
    super.key,
    required this.name,
    required this.image,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {

    return GestureDetector(

      onTap: () {

        Navigator.push(

          context,

          MaterialPageRoute(

            builder: (_) => DetailScreen(
              name: name,
              image: image,
              price: price,
            ),
          ),
        );
      },

      child: Container(

        decoration: BoxDecoration(

          color: Colors.white,

          borderRadius: BorderRadius.circular(25),

          boxShadow: [

            BoxShadow(
              color: Colors.pink.shade100,
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),

        child: Column(

          crossAxisAlignment:
          CrossAxisAlignment.center,

          children: [

            const SizedBox(height: 15),

            // PRODUCT IMAGE

            Hero(

              tag: image,

              child: Image.asset(
                image,
                height: 120,
                fit: BoxFit.contain,
              )
                  .animate(
                onPlay: (controller) =>
                    controller.repeat(reverse: true),
              )
                  .moveY(
                begin: -4,
                end: 4,
                duration: 2.seconds,
              ),
            ),

            const SizedBox(height: 15),

            // PRODUCT NAME

            Padding(

              padding:
              const EdgeInsets.symmetric(horizontal: 10),

              child: Text(

                name,

                textAlign: TextAlign.center,

                maxLines: 2,
                overflow: TextOverflow.ellipsis,

                style: GoogleFonts.poppins(

                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                  color: const Color(0xffD63384),

                ),
              ),
            ),

            const SizedBox(height: 8),

            // PRICE

            Text(

              price,

              style: GoogleFonts.poppins(

                color: Colors.pink,
                fontWeight: FontWeight.bold,
                fontSize: 16,

              ),
            ),

            const Spacer(),

            // BUTTON

            Container(

              width: double.infinity,
              height: 50,

              decoration: const BoxDecoration(

                color: Color(0xffF06292),

                borderRadius: BorderRadius.only(

                  bottomLeft: Radius.circular(25),
                  bottomRight: Radius.circular(25),

                ),
              ),

              child: Center(

                child: Text(

                  "Add To Cart",

                  style: GoogleFonts.poppins(

                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,

                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}