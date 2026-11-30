import 'package:flutter/material.dart';
import 'package:frontend/widgets/Navigation.dart';

void main(){
  runApp(My());
}

class My extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const Navigation(),
    );
  }
}
