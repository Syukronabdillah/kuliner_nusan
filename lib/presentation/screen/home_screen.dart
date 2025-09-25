import 'package:flutter/material.dart';
import 'package:food_app/presentation/screen/category_screen.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFDC091A),
        elevation: 0,
        toolbarHeight: 70,
        title: Align(
          alignment: Alignment.centerLeft,
          child: Image.asset(
            "assets/images/kuliner_nusantara.png",
            height: 50,
          ),
        ),
      ),
      body: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Image.asset(
                "assets/images/Group 214 (1).png",
                fit: BoxFit.cover,
                width: double.infinity,
                height: 211,
              ),
            ],
          ),

          const SizedBox(height: 20),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                children: [
                  buildMenuItem(context, "Daging", "assets/images/daging.png", "meatFoods"),
                  buildMenuItem(context, "Ikan", "assets/images/ikan.png", "fishFoods"),
                  buildMenuItem(context, "Sayur", "assets/images/sayur.png", "veggieFoods"),
                ],
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(bottom: 50),
            child: Image.asset(
              "assets/images/Group 216.png",
              width: 200,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildMenuItem(BuildContext context, String title, String imagePath, String categoryKey) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => CategoryScreen(category: categoryKey),
          ),
        );
      },
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Image.asset(
                imagePath,
                fit: BoxFit.cover,
              ),
            ),
            Container(
              width: double.infinity,
              color: const Color(0xFFD9D9D9),
              padding: const EdgeInsets.only(left: 8, top: 6, bottom: 6),
              alignment: Alignment.centerLeft,
              child: Text(
                title,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
