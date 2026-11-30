
import 'package:flutter/material.dart';
import 'package:frontend/shared.dart';
import 'package:lucide_icons_lite/lucide_icons_lite.dart';

class DailyMedicines extends StatefulWidget {
DailyMedicines({super.key});

@override 
State<DailyMedicines> createState() => _DailyMedicinesState();

}

class _DailyMedicinesState extends State<DailyMedicines> {
 List<Map> medicinesdataM = [{'name':'Metformin','dosage':500,'unit':'mg','day_time':'8:00 AM','status':'Taken'}];
 
 List<Map> medicinesdataA = [{'name':'Metformin-2','dosage':250,'unit':'mg','day_time':'2:00 PM','status':'Missed'}];
 
 List<Map> medicinesdataE = [{'name':'Dwa','dosage':200,'unit':'ml','day_time':'10:00 PM','status':'Upcoming'}];

                            

  
  Color chooseColor(int i,List<Map> medicinesdata){
    if(medicinesdata[i]['status'] == 'Taken') return const Color.fromARGB(255, 119, 201, 161);
    if(medicinesdata[i]['status'] == 'Missed') return const Color.fromARGB(255, 231, 118, 110);
    return const Color.fromARGB(255, 186, 186, 186);
  }

  Color chooseMain(int i,List<Map> medicinesdata){
    if(medicinesdata[i]['status'] == 'Taken') return const Color.fromARGB(255, 9, 89, 50);
    if(medicinesdata[i]['status'] == 'Missed') return  SharedColors.redMore;
    return const Color.fromARGB(255, 82, 82, 82);
  }

  @override   
  Widget build(BuildContext context){
    return Scaffold(
       backgroundColor: SharedColors.whitegeneral,
       body: ListView(
        scrollDirection: Axis.vertical,
        padding: EdgeInsets.all(28),
        children: [
          morningText,
          SizedBox(height: 25,),
          medicinesContainer(medicinesdataM),
          SizedBox(height: 45,),
          afterNoonText,
          SizedBox(height: 25,),
          medicinesContainer(medicinesdataA),
          SizedBox(height: 45,),
          eveningText,
          SizedBox(height: 25,),
          medicinesContainer(medicinesdataE)

        ],
       )
    );
  }

Widget get morningText => Text("MORNING",style:TextStyle(fontSize: 18,color:SharedColors.grey,fontWeight: FontWeight.w600),);
Widget get afterNoonText => Text("AFTERNOON",style:TextStyle(fontSize: 18,color:SharedColors.grey,fontWeight: FontWeight.w600),);
Widget get eveningText => Text("EVENING",style:TextStyle(fontSize: 18,color:SharedColors.grey,fontWeight: FontWeight.w600),);

Widget  medicinesContainer(List<Map> medicinesdata) => Container(padding: EdgeInsets.all(25),
                                  decoration: BoxDecoration(
                                    color: SharedColors.whitspecial,
                                    borderRadius: BorderRadius.all(Radius.circular(26)),
                                    boxShadow: [
                                             BoxShadow(
                                               color: Color(0x0A0F172A), 
                                               blurRadius: 10,
                                               spreadRadius: 0,
                                               offset: Offset(0, 2),
                                                ),         
                                                BoxShadow(
                                                color: Color(0x080F172A),
                                                blurRadius: 2,
                                                spreadRadius: 0,
                                                offset: Offset(0, 1),
                                                ),
                                    ],
                                    border: Border.all(
                                            color: Color(0x0A0F172A), 
                                            width: 1,
                                             )
                                  ),
                                  child:Column(
                                    children: [
                                      if(medicinesdata.length == 0) 
                                         Text('No Medicine for this period ',style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight(500),
                                          color: Colors.black
                                         ),)
                                      ,
                                      for(int i =0; i < medicinesdata.length; i++)
                                         Column(children: [
                                           Row(children: [
                                           Container(
                                            alignment: Alignment.center,
                                            height: 35,
                                            width: 35,
                                            decoration: BoxDecoration(
                                            color: chooseColor(i,medicinesdata),
                                            borderRadius: BorderRadius.all(Radius.circular(60)),
                                            ),
                                            child:Icon(LucideIcons.pill,color: chooseMain(i,medicinesdata),)
                                            ),
                                            SizedBox(width: 15,),
                                            Column(crossAxisAlignment: CrossAxisAlignment.start,children: [
                                                 Row(children: [
                                                   Text(medicinesdata[i]['name'],
                                                       style:TextStyle(
                                                       fontSize: 16,
                                                       fontWeight: FontWeight(600),
                                                       color: SharedColors.black
                                                      )),
                                                    Text(" ${medicinesdata[i]['dosage']} ${medicinesdata[i]['unit']}",
                                                       style:TextStyle(
                                                        fontSize: 16,
                                                        fontWeight: FontWeight(400),
                                                        color: const Color.fromARGB(255, 101, 95, 96)
                                                       ))
                                                
                                                 ],),
                                                 SizedBox(height: 5,),
                                               Row(children: [
                                                Text(medicinesdata[i]['day_time'],
                                                 style: TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight(300),
                                                color: const Color.fromARGB(255, 101, 95, 96)
                                               ),),
                                               SizedBox(width: 10,),
                                               Container(
                                                padding: EdgeInsets.all(4),
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(18),
                                                  color : chooseColor(i,medicinesdata)
                                                ),
                                        
                                                child: Text(medicinesdata[i]['status'],
                                                            style:TextStyle(
                                                             fontSize: 10,
                                                            fontWeight: FontWeight.w700,
                                                           color: chooseMain(i,medicinesdata)
                                                            )),
                                               )
                                               ],)  
                                            ],),
                                            Expanded(child: SizedBox()),
                                            Visibility(visible: (medicinesdata[i]['status'] == 'Taken') ?false:true,child:  ElevatedButton(onPressed: (){
                                              setState(() {
                                                medicinesdata[i]['status'] = 'Taken';
            
                                              });
                                            }, style: ElevatedButton.styleFrom(
                                              backgroundColor: SharedColors.red,
                                              foregroundColor: Colors.white
                                            ),
                                            child:Row(
                                              children: [
                                              Icon(Icons.done,color: Colors.white,),
                                              SizedBox(width: 2,),
                                              Text('Mark as Taken',style: TextStyle(fontSize: 12,fontWeight: FontWeight(600),
                                              color: Colors.white),),
                                              ],
                                            ))),
                                            Visibility(visible: (medicinesdata[i]['status'] == 'Taken') ? true:false,child:Container(
                                              height: 35,
                                              width: 35,
                                              decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(60),
                                                color : SharedColors.green
                                              ),
                                              child: Icon(Icons.done,color:Colors.white),)),
                                          ],),  
                                          if(i != medicinesdata.length -1 )
                                           Divider(color:Color.fromARGB(203, 229, 229, 236),
                                                 thickness: 1.4,height: 30,),
                                         ],)

                                    ],
                                  )
                                  );
}