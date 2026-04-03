import 'package:flutter/material.dart';


class TopBar extends StatelessWidget {
  const TopBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: EdgeInsetsGeometry.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: Colors.purple,
                child: Text("S",style: TextStyle(color: Colors.white),),
              ),
              SizedBox(width: 12,),
              chip("All", true),
              chip("Music", false),
              chip("Podcasts", false),
              chip("Audiobook", false)

            ],
          )
        ],
      ),
    );
  }
}

Widget chip(String text, bool active) {
  return Padding(
      padding: EdgeInsetsGeometry.only(left: 8),
    child: Container(
      padding: EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: active ? Colors.green : Colors.grey[900],
        borderRadius: BorderRadiusGeometry.circular(20),

      ),
      child: Text(text,style: TextStyle(color: Colors.white),),
    ),
  );
}
