import 'package:flutter/material.dart';
import 'package:frontend/widgets/SignIn.dart';

void main(){
  runApp(My());
}

class My extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:  SignInPage(),
    );
  }
}
