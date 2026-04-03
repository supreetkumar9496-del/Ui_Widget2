import 'package:first/BottomNav.dart';
import 'package:first/spotify/Bottom.dart';
import 'package:first/spotify/Mini.dart';
import 'package:first/spotify/NewRel.dart';
import 'package:first/spotify/Quickpick.dart';
import 'package:first/spotify/Recommended.dart';
import 'package:first/spotify/TopBar.dart';
import 'package:flutter/material.dart';



class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TopBar(),
                QuickPicksWidget(),
                NewRelease(),
                Recommended(),
                SizedBox(height: 80,)

              ],
            ),
          )
      ),
      bottomNavigationBar: BottomNavigation(),
      bottomSheet: MiniPlayer(),
    );
  }
}
