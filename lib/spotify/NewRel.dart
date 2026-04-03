import 'package:flutter/material.dart';


class NewRelease extends StatelessWidget {
  const NewRelease({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: EdgeInsetsGeometry.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("New release from",
          style: TextStyle(color: Colors.grey),
          ),
          Text("Badshah",
            style: TextStyle(color: Colors.white, fontSize: 22),
          ),
          SizedBox(height: 10,),
          Container(
            height: 120,
            decoration: BoxDecoration(
              color: Colors.grey[900],
              borderRadius: BorderRadiusGeometry.circular(10),
              image: DecorationImage(
                  image:  AssetImage("assets/badshah.jpg"),
                fit: BoxFit.cover,
              ),
            ),
          )
        ],
      ),
    );
  }
}
