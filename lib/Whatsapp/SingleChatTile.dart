import 'package:flutter/material.dart';


class ChatTile extends StatelessWidget {
  final String name;
  final String message;
  final String time;
  final String unread;
  const ChatTile({
    super.key,
    required this.name,
    required this.message,
    required this.time,
    required this.unread,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        radius: 25,
        backgroundColor: Colors.grey,
        backgroundImage: AssetImage("assets/image1.jpg"),
      ),
      title: Text(
        name,
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
      subtitle: Text(
        message,
        style: TextStyle(color: Colors.grey),
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(time, style: TextStyle(color: Colors.green),),
          if(unread.isEmpty)
            Container(
              margin: EdgeInsets.only(top: 5),
              padding: EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.green,
                shape: BoxShape.circle,
              ),
              child: Text(
                unread,
                style: TextStyle(color: Colors.white,
                fontSize: 12),
              ),
            )
        ],
      ),
    );
  }
}
