import 'package:flutter/material.dart';


class MiniPlayer extends StatelessWidget {
  const MiniPlayer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      decoration: BoxDecoration(
        color: Colors.green,
        borderRadius: BorderRadius.circular(12),

      ),
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        children: [
          CircleAvatar(backgroundColor: Colors.black,),

          SizedBox(width: 10,),
          Text("Ekaki - Ashish",
            style: TextStyle(color: Colors.white),
          ),
          Spacer(),
          Icon(Icons.play_arrow, color: Colors.white,),
          SizedBox(width: 10,)
        ],
      ),
    );
  }
}
