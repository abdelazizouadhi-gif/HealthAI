
import 'package:flutter/material.dart';
import 'package:frontend/shared.dart';
import 'package:lucide_icons_lite/lucide_icons_lite.dart';

List<Map> allMedicinesData = [
  {'name':'Metformin','dosage':500,'unit':'mg','form':'Tablet','frequency':'Twice daily','status':'Upcoming',
   'times':[{'time':'8:00 AM','status':'Taken'},{'time':'8:00 PM','status':'Upcoming'}],
   'note':'Take with food','start':'Aug 27','end':'Nov 25','days_left':45,'progress':0.5},
  {'name':'Lisinopril','dosage':10,'unit':'mg','form':'Tablet','frequency':'Once daily','status':'Missed',
   'times':[{'time':'9:00 AM','status':'Missed'}],
   'note':'Take at the same time each day','start':'Aug 12','end':null,'days_left':null,'progress':null},
  {'name':'Vitamin D3','dosage':1000,'unit':'IU','form':'Capsule','frequency':'Once daily','status':'Upcoming',
   'times':[{'time':'1:00 PM','status':'Upcoming'}],
   'note':'Take after lunch','start':'Sep 01','end':'Dec 01','days_left':60,'progress':0.35},
  {'name':'Amoxicillin','dosage':250,'unit':'mg','form':'Capsule','frequency':'Twice daily','status':'Taken',
   'times':[{'time':'8:00 AM','status':'Taken'},{'time':'2:00 PM','status':'Upcoming'}],
   'note':'Finish the full course','start':'Nov 20','end':'Nov 30','days_left':3,'progress':0.7},
];

class AllMedications extends StatefulWidget {
AllMedications({super.key});

@override
State<AllMedications> createState() => _AllMedicationsState();

}

class _AllMedicationsState extends State<AllMedications> {

  Color chooseColor(String status){
    if(status == 'Taken') return SharedColors.greenless;
    if(status == 'Missed') return const Color.fromARGB(255, 251, 233, 236);
    return const Color.fromARGB(255, 238, 238, 240);
  }

  Color chooseMain(String status){
    if(status == 'Taken') return SharedColors.green;
    if(status == 'Missed') return SharedColors.red;
    return const Color.fromARGB(255, 74, 74, 82);
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
       backgroundColor: SharedColors.whitegeneral,
       body: ListView(
        scrollDirection: Axis.vertical,
        padding: EdgeInsets.all(20),
        children: [
          for(int i = 0; i < allMedicinesData.length; i++)
            Column(children: [
              medicineCard(allMedicinesData[i]),
              SizedBox(height: 16,),
            ],)
        ],
       )
    );
  }

Widget medicineCard(Map medicine) => Container(padding: EdgeInsets.all(18),
                                  decoration: BoxDecoration(
                                    color: SharedColors.whitspecial,
                                    borderRadius: BorderRadius.all(Radius.circular(24)),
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
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      
                                      Row(crossAxisAlignment: CrossAxisAlignment.start,children: [
                                        Container(
                                          alignment: Alignment.center,
                                          height: 48,
                                          width: 48,
                                          decoration: BoxDecoration(
                                            color: SharedColors.redless,
                                            borderRadius: BorderRadius.all(Radius.circular(60)),
                                          ),
                                          child: Icon(LucideIcons.pill,color: SharedColors.red,),
                                        ),
                                        SizedBox(width: 14,),
                                        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start,children: [
                                          Text(medicine['name'],
                                              style:TextStyle(
                                              fontSize: 17,
                                              fontWeight: FontWeight(600),
                                              color: SharedColors.black
                                             )),
                                          SizedBox(height: 4,),
                                          Text("${medicine['dosage']} ${medicine['unit']} · ${medicine['form']} · ${medicine['frequency']}",
                                              style:TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight(400),
                                              color: SharedColors.grey
                                             )),
                                        ],)),
                                        statusBadge(medicine['status']),
                                      ],),
                                      SizedBox(height: 14,),
                                     
                                      Wrap(spacing: 8,runSpacing: 8,children: [
                                        for(Map t in medicine['times'])
                                          Container(
                                            padding: EdgeInsets.symmetric(horizontal: 10,vertical: 6),
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(20),
                                              color: chooseColor(t['status'])
                                            ),
                                            child: Row(mainAxisSize: MainAxisSize.min,children: [
                                              Icon(LucideIcons.clock,size: 14,color: chooseMain(t['status']),),
                                              SizedBox(width: 6,),
                                              Text(t['time'],
                                                  style: TextStyle(
                                                  fontSize: 13,
                                                  fontWeight: FontWeight(500),
                                                  color: chooseMain(t['status'])
                                                 )),
                                            ],),
                                          )
                                      ],),
                                      SizedBox(height: 14,),
                                      
                                      Row(children: [
                                        Icon(LucideIcons.utensils,size: 15,color: SharedColors.grey,),
                                        SizedBox(width: 8,),
                                        Expanded(child: Text(medicine['note'],
                                            style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight(400),
                                            color: SharedColors.grey
                                           ))),
                                      ],),
                                      Divider(color:Color.fromARGB(255, 238, 238, 242),
                                            thickness: 1,height: 28,),
                                      
                                      Row(children: [
                                        Icon(LucideIcons.calendar,size: 15,color: SharedColors.grey,),
                                        SizedBox(width: 8,),
                                        Text("${medicine['start']} – ${medicine['end'] ?? 'No end date'}",
                                            style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight(400),
                                            color: SharedColors.grey
                                           )),
                                        Expanded(child: SizedBox()),
                                        Text(medicine['days_left'] == null ? 'Ongoing' : "${medicine['days_left']} days left",
                                            style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight(700),
                                            color: SharedColors.black
                                           )),
                                      ],),
                                    
                                      Visibility(visible: medicine['progress'] != null,child: Padding(
                                        padding: EdgeInsets.only(top: 12),
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(10),
                                          child: LinearProgressIndicator(
                                            value: medicine['progress'] ?? 0,
                                            minHeight: 6,
                                            color: SharedColors.red,
                                            backgroundColor: const Color.fromARGB(255, 238, 238, 240),
                                          ),
                                        ),
                                      )),
                                    ],
                                  )
                                  );

Widget statusBadge(String status) => Container(
                                       padding: EdgeInsets.symmetric(horizontal: 10,vertical: 4),
                                       decoration: BoxDecoration(
                                         borderRadius: BorderRadius.circular(20),
                                         color: chooseColor(status)
                                       ),
                                       child: Text(status,
                                                   style:TextStyle(
                                                   fontSize: 12,
                                                   fontWeight: FontWeight.w600,
                                                   color: chooseMain(status)
                                                  )),
                                     );
}
