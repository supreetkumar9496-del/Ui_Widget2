import 'package:flutter/material.dart';

class FormWidget extends StatefulWidget {
  const FormWidget({super.key});

  @override
  State<FormWidget> createState() => _DropdownWidgetState();
}

class _DropdownWidgetState extends State<FormWidget> {
  String firstname = ' ';
  String lastname = ' ';
  String email = ' ';
  String password = ' ';
  final _formKey = GlobalKey<FormState>();

  //--------------FUNCTIONS----------------
  trysubmit(){
    final isvalid = _formKey.currentState!.validate();
    if(isvalid){
      _formKey.currentState!.save();
      submitform();
    }
    else{
      print('Error');
    }
  }

  submitform(){
    print(firstname);
    print(lastname);
    print(email);
    print(password);
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Form List'),
      ),
      body:Center(
        child: Container(
          margin: EdgeInsets.all(10),
          child: Form(
            key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    decoration: InputDecoration(
                      hintText: 'Enter First Name'
                    ),
                    key: ValueKey('firstname'),
                    validator: (value){
                      if(value.toString().isEmpty){
                        return 'First Name should not be empty';
                      }
                      else{
                        return null;
                      }
          
                    },
                    onSaved: (value){
                      firstname = value.toString();
                    },
                  ),

                  TextFormField(
                    decoration: InputDecoration(
                        hintText: 'Enter Last Name'
                    ),
                    key: ValueKey('lastname'),
                    validator: (value){
                      if(value.toString().isEmpty){
                        return 'Last Name should not be empty';
                      }
                      else{
                        return null;
                      }

                    },
                    onSaved: (value){
                      lastname = value.toString();
                    },
                  ),

                  TextFormField(
                    decoration: InputDecoration(
                        hintText: 'Enter Email'
                    ),
                    key: ValueKey('email'),
                    validator: (value){
                      if(value.toString().isEmpty){
                        return 'email should not be empty';
                      }
                      else{
                        return null;
                      }

                    },
                    onSaved: (value){
                      email = value.toString();
                    },
                  ),

                  TextFormField(
                    obscureText: true,
                    decoration: InputDecoration(
                        hintText: 'Enter password'
                    ),
                    key: ValueKey('Password'),
                    validator: (value){
                      if(value.toString().length<=5){
                        return 'password should be of length minimum 6';
                      }
                      else{
                        return null;
                      }

                    },
                    onSaved: (value){
                      password = value.toString();
                    },
                  ),
                  TextButton(onPressed: (){
                    trysubmit();
                  },
                      child: Text('Submit')
                  )
                ],
              )
          ),
        ),
      )
      );

  }
}

