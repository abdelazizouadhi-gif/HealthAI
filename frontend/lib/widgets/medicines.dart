import 'package:flutter/material.dart';
import 'package:frontend/widgets/dailyMed.dart';
import 'package:frontend/shared.dart';

class Medicines extends StatefulWidget {
Medicines({super.key});

@override  
State<Medicines> createState() => _MedicinesState();

}

class _MedicinesState extends State<Medicines>{
  bool search = true;
  @override  
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SharedColors.whitegeneral,
      body:ListView(
        scrollDirection: Axis.vertical,
        padding: EdgeInsets.all(28),
        children: [
            upBar,
            SizedBox(height: 20,),
            Visibility(visible: !search,child: searchField)
        ],
      )
    );
  }
  Widget get upBar => Row(children: [
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
         Text('My Medications',
              style:TextStyle(fontSize: 26,fontWeight: FontWeight.bold)),
         Text('Stay on track with your treatment.',
              style:TextStyle(fontSize: 14,color:SharedColors.grey,fontWeight: FontWeight.w400))
      ],
    ),
    Expanded(child: SizedBox()),
    Visibility(visible: search,child:  Container(height: 45,
              width: 45,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(60),
                color: SharedColors.whitspecial
              ),
              child: IconButton(onPressed: (){setState(() {
                search = !search;
              });},icon:Icon(Icons.search)),),),
    Visibility(visible: !search,child:  Container(height: 45,
              width: 45,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(60),
                color: SharedColors.whitspecial
              ),
              child: IconButton(onPressed: (){setState(() {
                search = !search;
              });},icon:Icon(Icons.close)),),),          
    SizedBox(width: 8,),
     Container(height: 42,
              width: 42,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(60),
                color: SharedColors.red
              ),
              child: IconButton(onPressed: (){setState(() {
                // fill it with adding new page 
              });},icon:Icon(Icons.add,color:SharedColors.whitspecial ,)),),
    
  ],);

Widget get searchField => TextField(
        decoration: InputDecoration(
          hintText: 'search for medicine',
          border: OutlineInputBorder(borderSide: BorderSide(color: const Color.fromARGB(255, 220, 27, 56),width: 1,style: BorderStyle.solid),
                                      borderRadius: BorderRadius.circular(18))
        ),
);
}