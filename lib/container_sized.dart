import 'package:flutter/material.dart';


class Container_Sized extends StatelessWidget {
  const Container_Sized({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(backgroundColor: Colors.purple, title: Text('Container and SizeBox'),
    ),
  body:
      Container(width: 50, height: 50, margin:EdgeInsets.all(10) , decoration: BoxDecoration(
          color: Colors.blue,
          //shape: BoxShape.circle,
       // borderRadius: BorderRadius.circular(20),
        borderRadius: BorderRadius.only(topLeft: Radius.circular(20)),
        boxShadow: [
          BoxShadow(
            blurRadius: 20,
            spreadRadius: 5,
            color: Colors.black
          )
        ]
      ),
          child: Center(child:
          Container(color: Colors.red,)
          //Text('Hello')
          )
      )
    );
  }
}