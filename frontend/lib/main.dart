import 'package:flutter/material.dart';
import 'package:frontend/widgets/LoginPage.dart';
import 'package:frontend/widgets/SignIn.dart';

void main(){
  runApp(My());
}

class My extends StatelessWidget{
  const My({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: SignInPage(),
    );
  }
}