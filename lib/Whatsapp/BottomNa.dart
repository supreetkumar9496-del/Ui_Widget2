import 'package:flutter/material.dart';

class BottomNaBar extends StatelessWidget {
  const BottomNaBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      backgroundColor: Color(0xFF0B141A),
      selectedItemColor: Colors.green,
      unselectedItemColor: Colors.grey,
      type: BottomNavigationBarType.fixed,
      items: [
        BottomNavigationBarItem(icon: Icon(Icons.chat), label: "Chats"),
        BottomNavigationBarItem(icon: Icon(Icons.update), label: "Updates"),
         BottomNavigationBarItem(icon: Icon(Icons.group), label: "groups"),
        BottomNavigationBarItem(icon: Icon(Icons.call), label: "Calls"),


      ],
    );
  }
}
