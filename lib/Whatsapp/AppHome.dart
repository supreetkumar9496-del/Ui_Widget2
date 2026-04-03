import 'package:first/Whatsapp/FilterChips.dart';
import 'package:first/Whatsapp/SearchBar.dart';
import 'package:flutter/material.dart';

import 'BottomNa.dart';
import 'ChatList.dart';



class WhatsAppHome extends StatelessWidget {
  const WhatsAppHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0B141A),
          appBar: AppBar(
        backgroundColor: Colors.white,
            elevation: 0,
            title: Text(
              "WhatsApp",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            actions: [
              Icon(Icons.qr_code_scanner),
              SizedBox(width: 15,),
              Icon(Icons.camera_alt_outlined),
              SizedBox(width: 15,),
              Icon(Icons.more_vert),
              SizedBox(width: 10,)
            ],
    ),
      body: Column(
        children: [
          SearchBarWidget(),
          FilterChips(),
          Expanded(child: ChatList()),
        ],
      ),

      floatingActionButton: FloatingActionButton(
          onPressed: (){},
        child: Icon(Icons.add),
      ),
      bottomNavigationBar: BottomNaBar(),
    );
  }
}
