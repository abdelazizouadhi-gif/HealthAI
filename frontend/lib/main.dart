import 'package:flutter/material.dart';
import 'package:frontend/widgets/profile.dart';
import 'package:frontend/shared.dart';
void main(){
  runApp(MaterialApp(
    home:Container(
      color: SharedColors.whitegeneral,
      child: Profile(),
    )));
}

