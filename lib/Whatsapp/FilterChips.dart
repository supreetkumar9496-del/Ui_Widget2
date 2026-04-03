import 'package:flutter/material.dart';

class FilterChips extends StatelessWidget {
  const FilterChips({super.key});



  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView(
        scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: 10),
        children: [
          chip("All", true),
          chip("Unread", false),
          chip("Favourites", false),
          chip("Groups",false),
          chip("+", false),

        ],
      ),
    );
  }
}


Widget chip(String text, bool active){
  return Container(
    margin: EdgeInsets.symmetric(horizontal: 5),
    padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
    decoration: BoxDecoration(
      color: active ? Color(0xFF103629) : Color(0xFF202C33),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Text(
      text,
      style: TextStyle(
        color: active ? Colors.green : Colors.white,
      ),
    ),
  );
}


