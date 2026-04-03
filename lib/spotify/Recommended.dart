import 'package:flutter/material.dart';



class Recommended extends StatelessWidget {
  const Recommended({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: EdgeInsetsGeometry.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Recommended for today",
            style: TextStyle(color: Colors.white, fontSize: 20),
          ),
          SizedBox(
            height: 160,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                BigCard(imagePath: "assets/image1.jpg", title: "Top Hits 2026"),
                BigCard(imagePath: "assets/image2.jpg", title: "Top Hits punjabi"),
                BigCard(imagePath: "assets/image2.jpg", title: "Top Hits punjabi"),
              ],
            ),
          )
        ],
      ),
    );
  }
}

class BigCard extends StatelessWidget {
  final String imagePath;
  final String title;
  const BigCard({super.key, required this.imagePath, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      margin: EdgeInsets.only(right: 10),
      decoration: BoxDecoration(
        color: Colors.grey[850],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
            child: Image.asset(
              imagePath,
              height: 110,
              width: 140,
              fit: BoxFit.cover,
            ),
          ),

          SizedBox(height: 6,),

          Padding(
              padding: EdgeInsets.symmetric(horizontal: 6),
            child: Text(
              title,
              style: TextStyle(color: Colors.white,fontSize: 13),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          )
        ],
      ),
    );
  }
}

