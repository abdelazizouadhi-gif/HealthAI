import 'package:flutter/material.dart';
import 'package:frontend/shared.dart';
import 'package:lucide_icons_lite/lucide_icons_lite.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final String _username = 'Abdelaziz';
  final int missedMedicines = 6;
  final int takenMedicines = 3;
  final int MedicinesNumberInWeek = 25;

  @override
  Widget build(BuildContext context) {
    final int todayMedicines = missedMedicines + takenMedicines;

    return Scaffold(
      backgroundColor: SharedColors.whitegeneral,
      body: Padding(
        padding: EdgeInsets.all(28),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    height: 50,
                    width: 50,
                    decoration: BoxDecoration(
                      color: SharedColors.redless,
                      shape: BoxShape.circle,
                    ),
                    child: Align(
                      alignment: Alignment.center,
                      child: Text(
                        "AM",
                        style: TextStyle(
                          color: SharedColors.red,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            "Welcome, ",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: SharedColors.black,
                            ),
                          ),
                          Text(
                            _username,
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: SharedColors.black,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        "Let's take care of your health today.",
                        style: TextStyle(
                          fontSize: 19,
                          color: SharedColors.grey,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 40),
              Container(
                padding: EdgeInsets.all(28),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      spreadRadius: 2,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Your Health Overview",
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: SharedColors.black,
                      ),
                    ),
                    Text(
                      "Today $takenMedicines of $todayMedicines doses taken",
                      style: TextStyle(fontSize: 14, color: SharedColors.grey),
                    ),
                    SizedBox(height: 20),

                    Row(
                      children: [
                        Container(width: 150, height: 150, color: Colors.amber),
                        SizedBox(width: 20),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Measurements · 7 days",
                              style: TextStyle(
                                fontSize: 15,
                                color: SharedColors.grey,
                              ),
                            ),
                            Text(
                              "$MedicinesNumberInWeek",
                              style: TextStyle(
                                fontSize: 17,
                                color: SharedColors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 20),
                            Text(
                              "Status",
                              style: TextStyle(
                                fontSize: 15,
                                color: SharedColors.grey,
                              ),
                            ),
                            status(missedMedicines),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Today's Medications",
                    style: TextStyle(
                      fontSize: 15,
                      color: SharedColors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: Text(
                      "View All Medications",
                      style: TextStyle(
                        fontSize: 15,
                        color: SharedColors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Health Tracking",
                    style: TextStyle(
                      fontSize: 15,
                      color: SharedColors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: Text(
                      "+ Add reading",
                      style: TextStyle(
                        fontSize: 15,
                        color: SharedColors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20,),
              GridView(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                    childAspectRatio: 1.2,

                ),
                children: [
                  buildHealthTracking("Weight", "kg", DateTime.now(), 78.5),
                  buildHealthTracking("Glucose", "mg/dL", DateTime.now(), 90),
                  buildHealthTracking("Blood Pressure", "mmHg", DateTime.now(), 130, 80),
                  buildHealthTracking("Heart Rate", "bpm", DateTime.now(), 70),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}

Widget status(int missed_Medicines) {
  if (missed_Medicines != 0) {
    return Container(
      child: Row(
        children: [
          Container(
            height: 10,
            width: 10,
            decoration: BoxDecoration(
              color: Colors.red,
              shape: BoxShape.circle,
            ),
          ),
          Text(
            "  $missed_Medicines dose need attention",
            style: TextStyle(
              fontSize: 15,
              color: SharedColors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  } else {
    return Container(
      child: Row(
        children: [
          Container(
            height: 10,
            width: 10,
            decoration: BoxDecoration(
              color: Colors.green,
              shape: BoxShape.circle,
            ),
          ),
          Text(
            "  On track today",
            style: TextStyle(
              fontSize: 15,
              color: SharedColors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

Widget buildHealthTracking(
  String type,
  String unit,
  DateTime date,
    double value1, [
  double? value2,
]) 
{

  IconData icon;

if (type == "Weight") {
  icon = LucideIcons.scale;
} else if (type == "Glucose") {
  icon = LucideIcons.droplet;
} else if (type == "Blood Pressure") {
  icon = LucideIcons.activity;
} else {
  icon = LucideIcons.heartPulse;
}
  return GestureDetector(
    child: Container(
      margin: EdgeInsets.all(10),
      height: 100,
      width: 170,
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            spreadRadius: 2,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                height: 40,
                width: 40,
                decoration: BoxDecoration(
                  color:  SharedColors.redless,
                  shape: BoxShape.circle,
                ),
              child: Icon(icon, color: SharedColors.redMore),
              ),
              Container(
                height: 40,
                width: 40,
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 224, 224, 224),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.add,),
              ),
            ],
          ),
          SizedBox(height: 10,),
          Text(type, style: TextStyle(fontSize: 15, color: SharedColors.grey)),
    
          Row(
            children: [
              Text(
                value2 == null ? "$value1 " : "$value1/$value2 ",
                style: TextStyle(
                  fontSize: 20,
                  color: SharedColors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                unit,
                style: TextStyle(fontSize: 15, color: SharedColors.grey),
              ),
            ],
          ),
          SizedBox(height: 10,),
            Text(
              "today  ${date.hour % 12 == 0 ? 12 : date.hour % 12}:${date.minute.toString().padLeft(2, '0')} ${date.hour >= 12 ? 'PM' : 'AM'}",
              style: TextStyle(fontSize: 15, color: SharedColors.grey),
            ),
        ],
      ),
    ),
  );
}
