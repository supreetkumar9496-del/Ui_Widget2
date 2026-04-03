import 'package:flutter/material.dart';

class BottomsheetWidget extends StatelessWidget {
  const BottomsheetWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Bottomsheet Widget', style: TextStyle(
          color: Colors.orange
        ),),

      ),
      body: Center(
        child: ElevatedButton(onPressed: (){
          showModalBottomSheet(
            backgroundColor: Theme.of(context).primaryColor,
            elevation: 0,
            isDismissible: false,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.only(topLeft: Radius.circular(20),
              topRight: Radius.circular(20))
            ),
              context: context,
              builder: (context){
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ListTile(
                      title: Text('Orange'),
                      subtitle: Text('Karan'),
                    ),

                    ListTile(
                      title: Text('Apple'),
                      subtitle: Text('Akshat'),
                    ),

                    ListTile(
                      title: Text('Mango'),
                      subtitle: Text('Rishika'),
                    ),

                    ListTile(
                      title: Text('Grapes'),
                      subtitle: Text('Priyanka'),
                    ),

                    ListTile(
                      title: Text('Chicken'),
                      subtitle: Text('Sapna'),
                    )
                  ],
                );
              });
        },
            child: Text('Show Bottom Sheet')),
      ),
    );
  }
}
