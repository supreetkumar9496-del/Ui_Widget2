import 'package:flutter/material.dart';

class SnackbarWidget extends StatelessWidget {
  const SnackbarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('AppBar'),
      ),
      body: Container(
        child: Center(
          child: ElevatedButton(onPressed: (){
            final snackbar = SnackBar(
              action: SnackBarAction(label: 'Undo', onPressed: (){}),
              shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(20)),
              behavior: SnackBarBehavior.floating,
              //padding: EdgeInsets.all(20),
              //duration: const Duration(microseconds: 3000),
              backgroundColor: Colors.red,
                content: Text('This is an error'));
            ScaffoldMessenger.of(context).showSnackBar(snackbar);
          },
              child: Text('Show Snack Bar')),
        ),
      ),
    );
  }
}
