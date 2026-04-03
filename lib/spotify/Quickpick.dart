import 'package:file/memory.dart';
import 'package:flutter/material.dart';


class QuickPicksWidget extends StatelessWidget {
  const QuickPicksWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
        crossAxisCount: 2,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      childAspectRatio: 3.5,
      padding: EdgeInsetsGeometry.all(12),
      children: [
            SmallCard(title: "G Drill",  imagePath: "assets/g.webp"),
            SmallCard(title: "DIVINE", imagePath: "assets/divine.jpg"),
        SmallCard(title: "Parmish Verma", imagePath: "assets/p.jpg"),
        SmallCard(title: "Champagne Talk", imagePath: "assets/k.jpg"),

      ],
    );
  }
}

class SmallCard extends StatelessWidget {
  final String title;
  final String imagePath;

  const SmallCard({super.key, required this.title, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsetsGeometry.all(6),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadiusGeometry.circular(6),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(6),
            child: Image.asset(
              imagePath,
                width: 50,
              height: 50,
              fit: BoxFit.cover,
            ),
          ),

          Expanded(
              child: Text(title,
              style: TextStyle(color: Colors.white,fontSize: 12),)
          ),
        ],
      ),
    ) ;
  }
}

