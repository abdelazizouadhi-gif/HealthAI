import 'package:flutter/material.dart';
import 'package:frontend/shared.dart';
import 'package:lucide_icons_lite/lucide_icons_lite.dart';

class Profile extends StatefulWidget {
 const  Profile({super.key});

  @override 
  State<Profile> createState() => ProfileState();
}

class ProfileState extends State<Profile> {
  bool personlizedWeight = false;
  bool personlizedBloodGlucose = false;
  bool personlizedHeartRate = false;
  bool personlizedBloodPressure = false;
  
  bool personlizedAiWeight = false;
  bool personlizedAiBloodGlucose = false;
  bool personlizedAiHeartRate = false;
  bool personlizedAiBloodPressure = false;
  bool personlizedAiMedicine = false;

  bool personlizedNotification = false;

  @override
  void initState() {
    // here give each one value from the preferences 
  super.initState();
  personlizedWeight = true;
  personlizedBloodGlucose = true;
  personlizedHeartRate= true;
  personlizedBloodPressure = true;
  
  personlizedAiWeight = true;
  personlizedAiBloodGlucose = true;
  personlizedAiHeartRate = true;
  personlizedAiBloodPressure = true;
  personlizedAiMedicine = true;

  personlizedNotification = true;
  }

  @override build(BuildContext context){
    return Scaffold(
      backgroundColor: SharedColors.whitegeneral,
      body: ListView(
        scrollDirection: Axis.vertical,
        padding: EdgeInsets.all(28),
        children: [
             profileText,
             profileSecondText,
             SizedBox(height:25),
             profileCard,
             SizedBox(height:60),
             personalInfoText,
             SizedBox(height: 25,),
             personalInfoContainer,
             SizedBox(height: 25,),
             preferencesText,
             preferencesSubText,
             SizedBox(height: 25,),
             prefrencesContainer,
             SizedBox(height: 25,),
             aiPreferencesText,
             aiPreferencesSubText,
             SizedBox(height: 25,),
             aiPrefrencesContainer,
             SizedBox(height: 25,),
             notificationsText,
             SizedBox(height: 25,),
             notificationsContainer,
             SizedBox(height: 25,),
             privacyText,
             SizedBox(height: 25,),
             privacyContainer,
             SizedBox(height: 25,),
             logout,
             SizedBox(height: 100,)
        ]
      )
    );
  }


 Widget get profileText => Text('Profile',
                          style:TextStyle(fontSize: 36,fontWeight: FontWeight.bold));
                
 Widget get profileSecondText => Text('Settings, privacy and preferences',
                                     style:TextStyle(fontSize: 18,color:SharedColors.grey,fontWeight: FontWeight.w400));
Widget get profileCard => Container(padding: EdgeInsets.all(25),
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
                                  child:Row(children: [
                                    Container(
                                      height: 90,
                                      width: 90,
                                      padding:EdgeInsets.all(25),
                                      decoration: BoxDecoration(
                                        color: SharedColors.redMore,
                                        borderRadius: BorderRadius.all(Radius.circular(45))
                                      ),
                                      // here the text will be replaced from preferences 
                                      child: Text('AB',style: TextStyle(
                                        fontSize: 30,
                                        fontWeight: FontWeight.bold,
                                        color : SharedColors.whitegeneral
                                      ),),
                                    ),
                                    SizedBox(width: 16,),
                                    Column(crossAxisAlignment: CrossAxisAlignment.start,children: [
                                         // also from here get the data from the preferences 
                                          Text('Abderrahmen',
                                          style:TextStyle(fontSize: 26,fontWeight: FontWeight.bold,color:SharedColors.black)),
                                          SizedBox(height: 10,),
                                          Text('abdoudadoi01@gmail.com',style:TextStyle(fontSize: 20,fontWeight: FontWeight.w400,color:SharedColors.grey)) 
                                    ],)
                                  ],));
Widget get personalInfoText => Text('Personal Information',
                                     style:TextStyle(fontSize: 20,color:SharedColors.grey,fontWeight: FontWeight.w500));
Widget get personalInfoContainer => Container(alignment: Alignment.center
                                  ,padding: EdgeInsets.all(15),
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
                                  ),child: Column(children: [
                                    ListTile(
                                       leading: Container(
                                        alignment: Alignment.center,
                                        height: 50,
                                        width: 50,
                                  decoration: BoxDecoration(
                                    color: const Color.fromARGB(255, 217, 217, 223),
                                    borderRadius: BorderRadius.all(Radius.circular(60)),
                                  ),
                                  child:Icon(Icons.person_outline,color: Colors.black,)
                                       ),
                                  title: Text('Acount Details & Edit',
                                               style:TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight.w600
                                               )),
                                  // navigation here 
                                  trailing: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_forward)),
                                  ),
                                   Divider(color:Color.fromARGB(203, 229, 229, 236),
                                   thickness: 1.4,height: 30,),
                                    ListTile(
                                       leading: Container(
                                        alignment: Alignment.center,
                                        height: 50,
                                        width: 50,
                                  decoration: BoxDecoration(
                                    color: const Color.fromARGB(255, 217, 217, 223),
                                    borderRadius: BorderRadius.all(Radius.circular(60)),
                                  ),
                                  child:Icon(LucideIcons.keyRound,color: Colors.black,)
                                       ),
                                  title: Text('Password & Security',
                                               style:TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight(600)
                                               )),
                                  // navigation here 
                                  trailing: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_forward)),
                                  ),
                                  ],)
                                );

 Widget get preferencesText => Text('Health Tracking',
                                     style:TextStyle(fontSize: 20,color:SharedColors.grey,fontWeight: FontWeight.w500));
 Widget get preferencesSubText => Text('Choose wich measurements appear on your dashboard',
                                     style:TextStyle(fontSize: 16,color:SharedColors.grey,fontWeight: FontWeight.w400));
Widget get prefrencesContainer => Container(alignment: Alignment.center
                                  ,padding: EdgeInsets.all(15),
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
                                  ),child: Column(children: [
                                    ListTile(
                                       leading: Container(
                                        alignment: Alignment.center,
                                        height: 50,
                                        width: 50,
                                  decoration: BoxDecoration(
                                    color: const Color.fromARGB(255, 217, 217, 223),
                                    borderRadius: BorderRadius.all(Radius.circular(60)),
                                  ),
                                  child:Icon(LucideIcons.scale,color: Colors.black,)
                                       ),
                                  title: Text('Weight',
                                               style:TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight.w600
                                               )),
                                  // swithing here , update prefrences 
                                  trailing: Switch(value: personlizedWeight, onChanged: (bool newValue){
                                    personlizedWeight = newValue;
                                    setState(() {
                                      
                                    });
                                  },
                                   activeThumbColor: SharedColors.redMore,),


                                  ),
                                   Divider(color:Color.fromARGB(203, 229, 229, 236),
                                   thickness: 1.4,height: 30,),
                                    ListTile(
                                       leading: Container(
                                        alignment: Alignment.center,
                                        height: 50,
                                        width: 50,
                                  decoration: BoxDecoration(
                                    color: const Color.fromARGB(255, 217, 217, 223),
                                    borderRadius: BorderRadius.all(Radius.circular(60)),
                                  ),
                                  child:Icon(LucideIcons.droplet,color: Colors.black,)
                                       ),
                                  title: Text('Blood glucose',
                                               style:TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight.w600
                                               )),
                                  // swithing here , update prefrences 
                                  trailing: Switch(value: personlizedBloodGlucose, onChanged: (bool newValue){
                                    personlizedBloodGlucose = newValue;
                                    setState(() {
                                      
                                    });
                                  },
                                   activeThumbColor: SharedColors.redMore,),


                                  ),
                                   Divider(color:Color.fromARGB(203, 229, 229, 236),
                                   thickness: 1.4,height: 30,),
                                    ListTile(
                                       leading: Container(
                                        alignment: Alignment.center,
                                        height: 50,
                                        width: 50,
                                  decoration: BoxDecoration(
                                    color: const Color.fromARGB(255, 217, 217, 223),
                                    borderRadius: BorderRadius.all(Radius.circular(60)),
                                  ),
                                  child:Icon(LucideIcons.heartPulse,color: Colors.black,)
                                       ),
                                  title: Text('Blood pressure',
                                               style:TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight.w600
                                               )),
                                  // swithing here , update prefrences 
                                  trailing: Switch(value: personlizedBloodPressure, onChanged: (bool newValue){
                                    personlizedBloodPressure = newValue;
                                    setState(() {
                                      
                                    });
                                  },
                                   activeThumbColor: SharedColors.redMore,),


                                  ),
                                   Divider(color:Color.fromARGB(203, 229, 229, 236),
                                   thickness: 1.4,height: 30,),
                                    ListTile(
                                       leading: Container(
                                        alignment: Alignment.center,
                                        height: 50,
                                        width: 50,
                                  decoration: BoxDecoration(
                                    color: const Color.fromARGB(255, 217, 217, 223),
                                    borderRadius: BorderRadius.all(Radius.circular(60)),
                                  ),
                                  child:Icon(LucideIcons.activity,color: Colors.black,)
                                       ),
                                  title: Text('Heart rate',
                                               style:TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight.w600
                                               )),
                                  // swithing here , update prefrences 
                                  trailing: Switch(value: personlizedHeartRate, onChanged: (bool newValue){
                                    personlizedHeartRate = newValue;
                                    setState(() {
                                      
                                    });
                                  },
                                   activeThumbColor: SharedColors.redMore,),
                                  )
                                  ],)
                                );

Widget get aiPreferencesText => Text('Ai personalization',
                                     style:TextStyle(fontSize: 20,color:SharedColors.grey,fontWeight: FontWeight.w500));
Widget get aiPreferencesSubText => Text('Control exactly which data the Al Assistant can use to personlize answers',
                                     style:TextStyle(fontSize: 16,color:SharedColors.grey,fontWeight: FontWeight.w400));
Widget get aiPrefrencesContainer => Container(alignment: Alignment.center
                                  ,padding: EdgeInsets.all(15),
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
                                  ),child: Column(children: [
                                    ListTile(
                                       leading: Container(
                                        alignment: Alignment.center,
                                        height: 50,
                                        width: 50,
                                  decoration: BoxDecoration(
                                    color: const Color.fromARGB(255, 217, 217, 223),
                                    borderRadius: BorderRadius.all(Radius.circular(60)),
                                  ),
                                  child:Icon(LucideIcons.pill,color: Colors.black,)
                                       ),
                                  title: Text('Medications & Dose history',
                                               style:TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight.w600
                                               ),),
                                   trailing: Switch(value: personlizedAiMedicine, onChanged: (bool newValue){
                                    personlizedAiMedicine = newValue;
                                    setState(() {
                                      
                                    });
                                   },
                                   activeThumbColor: SharedColors.redMore,),),
                                   Divider(color:Color.fromARGB(203, 229, 229, 236),
                                   thickness: 1.4,height: 30,),
                                    ListTile(
                                       leading: Container(
                                        alignment: Alignment.center,
                                        height: 50,
                                        width: 50,
                                  decoration: BoxDecoration(
                                    color: const Color.fromARGB(255, 217, 217, 223),
                                    borderRadius: BorderRadius.all(Radius.circular(60)),
                                  ),
                                  child:Icon(LucideIcons.scale,color: Colors.black,)
                                       ),
                                  title: Text('Weight',
                                               style:TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight.w600
                                               )),
                                  // swithing here , update prefrences 
                                  trailing: Switch(value: personlizedAiWeight, onChanged: (bool newValue){
                                    personlizedAiWeight = newValue;
                                    setState(() {
                                      
                                    });
                                  },
                                   activeThumbColor: SharedColors.redMore,),


                                  ),
                                   Divider(color:Color.fromARGB(203, 229, 229, 236),
                                   thickness: 1.4,height: 30,),
                                    ListTile(
                                       leading: Container(
                                        alignment: Alignment.center,
                                        height: 50,
                                        width: 50,
                                  decoration: BoxDecoration(
                                    color: const Color.fromARGB(255, 217, 217, 223),
                                    borderRadius: BorderRadius.all(Radius.circular(60)),
                                  ),
                                  child:Icon(LucideIcons.droplet,color: Colors.black,)
                                       ),
                                  title: Text('Blood glucose',
                                               style:TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight.w600
                                               )),
                                  // swithing here , update prefrences 
                                  trailing: Switch(value: personlizedAiBloodGlucose, onChanged: (bool newValue){
                                    personlizedAiBloodGlucose = newValue;
                                    setState(() {
                                      
                                    });
                                  },
                                   activeThumbColor: SharedColors.redMore,),


                                  ),
                                   Divider(color:Color.fromARGB(203, 229, 229, 236),
                                   thickness: 1.4,height: 30,),
                                    ListTile(
                                       leading: Container(
                                        alignment: Alignment.center,
                                        height: 50,
                                        width: 50,
                                  decoration: BoxDecoration(
                                    color: const Color.fromARGB(255, 217, 217, 223),
                                    borderRadius: BorderRadius.all(Radius.circular(60)),
                                  ),
                                  child:Icon(LucideIcons.heartPulse,color: Colors.black,)
                                       ),
                                  title: Text('Blood pressure',
                                               style:TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight.w600
                                               )),
                                  // swithing here , update prefrences 
                                  trailing: Switch(value: personlizedAiBloodPressure, onChanged: (bool newValue){
                                    personlizedAiBloodPressure = newValue;
                                    setState(() {
                                    
                                    });
                                  },
                                   activeThumbColor: SharedColors.redMore,),


                                  ),
                                   Divider(color:Color.fromARGB(203, 229, 229, 236),
                                   thickness: 1.4,height: 30,),
                                    ListTile(
                                       leading: Container(
                                        alignment: Alignment.center,
                                        height: 50,
                                        width: 50,
                                  decoration: BoxDecoration(
                                    color: const Color.fromARGB(255, 217, 217, 223),
                                    borderRadius: BorderRadius.all(Radius.circular(60)),
                                  ),
                                  child:Icon(LucideIcons.activity,color: Colors.black,)
                                       ),
                                  title: Text('Heart rate',
                                               style:TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight.w600
                                               )),
                                  // swithing here , update prefrences 
                                  trailing: Switch(value: personlizedAiHeartRate, onChanged: (bool newValue){
                                    personlizedAiHeartRate = newValue;
                                    setState(() {
                                      
                                    });
                                  },
                                   activeThumbColor: SharedColors.redMore,),
                                  )
                                  ],)
                                );


Widget get notificationsText => Text('Notifications',
                                     style:TextStyle(fontSize: 20,color:SharedColors.grey,fontWeight: FontWeight.w500));

Widget get notificationsContainer => Container(alignment: Alignment.center
                                  ,padding: EdgeInsets.all(15),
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
                                  ),child: ListTile(
                                       leading: Container(
                                        alignment: Alignment.center,
                                        height: 50,
                                        width: 50,
                                  decoration: BoxDecoration(
                                    color: const Color.fromARGB(255, 217, 217, 223),
                                    borderRadius: BorderRadius.all(Radius.circular(60)),
                                  ),
                                  child:Icon(LucideIcons.bell,color: Colors.black,)
                                       ),
                                  title: Text('Medications reminders',
                                               style:TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight.w600
                                               ),),
                                  subtitle: Text('Alerts at each scheduled dose time',
                                  style:TextStyle(color: SharedColors.grey)),
                                   trailing: Switch(value: personlizedNotification, onChanged: (bool newValue){
                                    personlizedNotification = newValue;
                                    setState(() {
                                      
                                    });
                                   },
                                   activeThumbColor: SharedColors.redMore,),),);


Widget get privacyText => Text('Privacy & Data ',
                                     style:TextStyle(fontSize: 20,color:SharedColors.grey,fontWeight: FontWeight.w500));
Widget get privacyContainer => Container(alignment: Alignment.center
                                  ,padding: EdgeInsets.all(15),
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
                                  ),child: Column(children: [
                                    ListTile(
                                       leading: Container(
                                        alignment: Alignment.center,
                                        height: 50,
                                        width: 50,
                                  decoration: BoxDecoration(
                                    color: const Color.fromARGB(255, 217, 217, 223),
                                    borderRadius: BorderRadius.all(Radius.circular(60)),
                                  ),
                                  child:Icon(LucideIcons.shieldCheck,color: Colors.black,)
                                       ),
                                  title: Text('Privacy policy ',
                                               style:TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight.w600
                                               )),
                                  // navigation here 
                                  trailing: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_forward)),
                                  ),
                                   Divider(color:Color.fromARGB(203, 229, 229, 236),
                                   thickness: 1.4,height: 30,),
                                    ListTile(
                                       leading: Container(
                                        alignment: Alignment.center,
                                        height: 50,
                                        width: 50,
                                  decoration: BoxDecoration(
                                    color: const Color.fromARGB(255, 217, 217, 223),
                                    borderRadius: BorderRadius.all(Radius.circular(60)),
                                  ),
                                  child:Icon(Icons.file_download_outlined,color: Colors.black,)
                                       ),
                                  title: Text('Export my data',
                                               style:TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight(600)
                                               )),
                                  // navigation here 
                                  trailing: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_forward)),
                                  ),
                                   Divider(color:Color.fromARGB(203, 229, 229, 236),
                                   thickness: 1.4,height: 30,),
                                   ListTile(
                                       leading: Container(
                                        alignment: Alignment.center,
                                        height: 50,
                                        width: 50,
                                  decoration: BoxDecoration(
                                    color: const Color.fromARGB(255, 217, 217, 223),
                                    borderRadius: BorderRadius.all(Radius.circular(60)),
                                  ),
                                  child:Icon(LucideIcons.fileText,color: Colors.black,)
                                       ),
                                  
                                  title: Text('Medical disclaimer',
                                               style:TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight.w600
                                               )),
                                  // navigation here 
                                  trailing: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_forward)),
                                  ),
                                   Divider(color:Color.fromARGB(203, 229, 229, 236),
                                   thickness: 1.4,height: 30,),
                                    ListTile(
                                       leading: Container(
                                        alignment: Alignment.center,
                                        height: 50,
                                        width: 50,
                                  decoration: BoxDecoration(
                                    color: const Color.fromARGB(255, 237, 142, 142),
                                    borderRadius: BorderRadius.all(Radius.circular(60)),
                                  ),
                                  child:Icon(Icons.delete_outline,color: Colors.black,)
                                       ),
                                  title: Text('Delete account',
                                               style:TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight(600),
                                                color: SharedColors.redMore
                                               )),
                                  // navigation here 
                                  trailing: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_forward)),
                                  ),
                                  ],)
                                );

Widget get logout => SizedBox(height: 70,width: double.infinity,child:ElevatedButton(onPressed: (){},
                                                            style: ElevatedButton.styleFrom(
                                                            backgroundColor: SharedColors.whitspecial,
                                                            
                                                           ) ,child: Row(mainAxisAlignment: MainAxisAlignment.center,
                                                           crossAxisAlignment: CrossAxisAlignment.center,
                                                            children: [Icon(Icons.logout_outlined,color:SharedColors.redMore),
                                                            SizedBox(width: 25,),
                                                            Text('Logout ',style: TextStyle(color:SharedColors.redMore,
                                                           fontSize: 20,fontWeight: FontWeight(600)),),],))   
                                                           );

}