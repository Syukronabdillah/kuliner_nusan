import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../data/data_listt.dart';
import '../screen/detail_screen.dart';

class CategoryScreen extends StatelessWidget {
  final String category;
  const CategoryScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final CategoryData data = getCategory(category);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFDC091A),
        elevation: 0,
        toolbarHeight: 70,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Colors.white,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Align(
          alignment: Alignment.centerRight,
          child: Image.asset(
            "assets/images/kuliner_nusantara.png",
            height: 45,
          ),
        ),
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Banner image
          Image.asset(
            data.bannerImage,
            width: double.infinity,
            height: 252,
            fit: BoxFit.cover,
          ),

          const SizedBox(height: 75),

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: data.foods.length,
              itemBuilder: (context, index) {
                final food = data.foods[index];
                final colors = [Colors.amber, Colors.deepOrange, Colors.redAccent];
                final color = colors[index % colors.length];

                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  width: 367,
                  height: 95,
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    leading: ClipOval(
                      child: Image.asset(
                        food['image']!,
                        width: 60.02,
                        height: 60.02,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(
                      food['title']!,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 23,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailScreen(
                            title: food['title']!,
                            description: food['description'] !,
                            youtubeUrl: food['youtubeUrl'] !,
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: Center(
              child: Image.asset(
                "assets/images/Group 216.png",
                height: 86,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
