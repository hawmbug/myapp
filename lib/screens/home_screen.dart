import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../widgets/product_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // LIST PRODUCT
    final List products = [
      {
        "name": "Pink Glow Serum",
        "price": "\$29",
        "image": "assets/images/serum.png",
      },
      {
        "name": "Hydra Moisturizer",
        "price": "\$35",
        "image": "assets/images/moist.png",
      },
      {
        "name": "Soft Cleanser",
        "price": "\$18",
        "image": "assets/images/cleanser.png",
      },
      {
        "name": "Glass Skin Toner",
        "price": "\$22",
        "image": "assets/images/toner.png",
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xffFFF5F7),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "KANOLA",
              style: GoogleFonts.playfairDisplay(
                color: const Color(0xffD63384),
                fontWeight: FontWeight.bold,
                fontSize: 28,
              ),
            ),
            Text(
              "Glow Naturally ✨",
              style: GoogleFonts.poppins(
                color: Colors.pink,
                fontSize: 12,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.notifications_none,
              color: Color(0xffD63384),
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.favorite_border,
              color: Color(0xffD63384),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // SEARCH BAR

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.pink.shade100,
                      blurRadius: 10,
                    )
                  ],
                ),
                child: TextField(
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: "Search skincare...",
                    hintStyle: GoogleFonts.poppins(),
                    icon: const Icon(
                      Icons.search,
                      color: Colors.pink,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              // BANNER

              Container(
                height: 180,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xffF8BBD0),
                      Color(0xffF06292),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      top: 25,
                      left: 25,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Beauty\nStarts Here",
                            style: GoogleFonts.playfairDisplay(
                              fontSize: 30,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            "Healthy & glowing skin ✨",
                            style: GoogleFonts.poppins(
                              color: Colors.white70,
                            ),
                          ),
                          const SizedBox(height: 20),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              "Shop Now",
                              style: GoogleFonts.poppins(
                                color: Colors.pink,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                    Positioned(
                      right: 10,
                      bottom: 0,
                      child: Image.asset(
                        "assets/images/skincare.png",
                        height: 160,
                      ),
                    )
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // CATEGORY TITLE

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Popular Products",
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xffD63384),
                    ),
                  ),
                  Text(
                    "See All",
                    style: GoogleFonts.poppins(
                      color: Colors.pink,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // PRODUCT GRID

              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: products.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  childAspectRatio: 0.68,
                ),
                itemBuilder: (_, index) {
                  final product = products[index];

                  return ProductCard(
                    name: product['name'],
                    image: product['image'],
                    price: product['price'],
                  );
                },
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
