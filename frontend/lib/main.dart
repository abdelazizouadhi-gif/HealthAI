import 'package:flutter/material.dart';

void main(){
  runApp(My());
}

class My extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Container(child:Icon(Icons.person_2))
      ),
    );
  }
}