import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class ImageWidget extends StatelessWidget {
  const ImageWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Doraemon Image'),
      ),
    body: Center(
      child: Container(
        height: 200,
        width: 300,
        //color: Colors.red,

      child: CachedNetworkImage(imageUrl: 'https://miro.medium.com/1*w4MhPHkH-c_EAnsRXeB68Q.jpeg',
      placeholder: (context,url) =>CircularProgressIndicator(),
       errorWidget: (context, url, error) => Icon(Icons.error),),
      ),
    ),
    );
  }
}
