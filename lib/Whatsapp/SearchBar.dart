import 'package:flutter/material.dart';


class SearchBarWidget extends StatelessWidget {
  const SearchBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: EdgeInsets.all(12),
      child: Container(
        height: 45,
        decoration: BoxDecoration(
          color: Color(0xFF202C33),
          borderRadius: BorderRadius.circular(25),
        ),
        child: TextField(
          style: TextStyle(color: Colors.white),
          decoration: InputDecoration(
            hintText: "Ask Meta AI or Search",
            hintStyle: TextStyle(color: Colors.grey),
            prefixIcon: Icon(Icons.search, color: Colors.grey,),
            border: InputBorder.none,
          ),
        ),
      ),
    );
  }
}
