import 'package:flutter/material.dart';



class TabbarWidget extends StatelessWidget {
  const TabbarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      initialIndex: 2,
        length: 3,
        child:  Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.blue,
            title: Text('Whatsapp'),
            bottom: TabBar(

              indicatorWeight: 10,
              indicatorColor: Colors.black,
                tabs: [
              Tab(icon: Icon(Icons.chat),text: 'Chats',),
              Tab(icon: Icon(Icons.chat_bubble),text: 'Status',),
              Tab(icon: Icon(Icons.call),text: 'Calls',),

            ]),
          ),
          body: TabBarView(children: [
            Container(
              child: Center(
                child: Text('Chats', style: TextStyle(fontSize: 30),),
              ),
            ),

            Container(
              child: Center(
                child: Text('Status', style: TextStyle(fontSize: 30),),
              ),
            ),

            Container(
              child: Center(
                child: Text('Calls', style: TextStyle(fontSize: 30),),
              ),
            ),
          ]),
        ),
    );
  }
}
