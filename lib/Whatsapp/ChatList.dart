import 'package:flutter/material.dart';

import 'SingleChatTile.dart';



class ChatList extends StatelessWidget {
  const ChatList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        ChatTile(
          name: "WhatsApp",
          message: "New: Leave a message after a....",
          time: "8:15 am",
          unread: "1",

        ),
        ChatTile(
          name: "WhatsApp",
          message: "New: Leave a message after a....",
          time: "8:15 am",
          unread: "1",

        ),
        ChatTile(
          name: "WhatsApp",
          message: "New: Leave a message after a....",
          time: "8:15 am",
          unread: "1",

        ),
        ChatTile(
          name: "WhatsApp",
          message: "New: Leave a message after a....",
          time: "8:15 am",
          unread: "1",

        ),
      ],
    );
  }
}
