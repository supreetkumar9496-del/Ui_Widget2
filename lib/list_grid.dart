import 'package:flutter/material.dart';

class ListGrid extends StatefulWidget {
  const ListGrid({super.key});

  @override
  State<ListGrid> createState() => _ListGridState();
}

class _ListGridState extends State<ListGrid> {
  List<String> fruits = ['Orange', 'Apple', 'Banana'];
  Map fruits_person = {
    'fruits' : ['Orange', 'Apple', 'Banana'],
    'names'  : ['Karan','Supreet','Mridul']
  };
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('List and Grid'),
        backgroundColor: Colors.red,
        elevation: 0,
      ),
      body: Container(
        //child: ListView.builder(
         // itemCount: fruits.length,
         // itemBuilder: (context,index){
          //  return Card(child: ListTile(
            //  onTap: (){
            //    print((fruits_person['names'][index]));
            //  },
            //  leading: Icon(Icons.person),
             // title: Text(fruits_person['fruits'][index]),
          //    subtitle: Text(fruits_person['names'][index]),
         //   ),
         //   );
         // }

        //),

        //child: GridView(gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3,
       // crossAxisSpacing: 20,mainAxisSpacing: 20,childAspectRatio: 2/3),

       // children: [
         // Card(
           // child: Center(child: Text('Orange')),
          //),
         // Card(
           // child: Center(child: Text('Orange')),
          //),
          //Card(
           // child: Center(child: Text('Orange')),
         // ),
         // Card(
           // child: Center(child: Text('Orange')),
         // ),
       // ],
       // ),

        child: GridView.builder(gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
            itemCount: fruits.length,
            itemBuilder: (context,index){
          return Card(child: Center(child: Text(fruits[index]),
          ),);
            }
        ),
      ),
    );
  }
}
