import 'package:first/Alert.dart';
import 'package:first/Animated_text.dart';
import 'package:first/BottomNav.dart';
import 'package:first/BottomSheet.dart';
import 'package:first/Dismissible.dart';
import 'package:first/Drawer.dart';
import 'package:first/Dropdown.dart';
import 'package:first/Form.dart';
import 'package:first/Geolocator.dart';
import 'package:first/Image.dart';
import 'package:first/Image_Picker.dart';
import 'package:first/Project1.dart';
import 'package:first/RowsCols.dart';
import 'package:first/SnackBar.dart';
import 'package:first/Stack.dart';
import 'package:first/UI.dart';
import 'package:first/Whatsapp/AppHome.dart';
import 'package:first/button.dart';
import 'package:first/list_grid.dart';
import 'package:first/pages/home.dart';
import 'package:first/spotify/starting.dart';
import 'package:first/utils/colors.dart';
import 'package:flutter/material.dart';

import 'NetflixUi.dart';
import 'Tabbar.dart';
import 'container_sized.dart';


void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
          brightness: Brightness.light,
          primaryColor: AppColors.bgColor ),
      home: WhatsAppHome(),
    );
  }
}
