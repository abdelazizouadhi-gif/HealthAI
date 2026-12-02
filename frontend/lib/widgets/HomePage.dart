import 'package:flutter/material.dart';
import 'package:frontend/shared.dart';
import 'package:lucide_icons_lite/lucide_icons_lite.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final String _username = 'Abdelaziz';
  int missedMedicines = 6;
  int takenMedicines = 3;
  final int MedicinesNumberInWeek = 25;
  List<Map> todayList = [
    {'name': 'Amoxicillin', 'dosage': 250, 'unit': 'mg', 'day_time': '8:00 AM', 'status': 'Missed'},
    {'name': 'Lisinopril', 'dosage': 10, 'unit': 'mg', 'day_time': '9:00 AM', 'status': 'Missed'},
    {'name': 'Vitamin D3', 'dosage': 1000, 'unit': 'IU', 'day_time': '1:00 PM', 'status': 'Upcoming'},
  ];

  Color chooseColor(String status) {
    if (status == 'Taken') return SharedColors.greenless;
    if (status == 'Missed') return const Color.fromARGB(255, 251, 233, 236);
    return const Color.fromARGB(255, 238, 238, 240);
  }

  Color chooseMain(String status) {
    if (status == 'Taken') return SharedColors.green;
    if (status == 'Missed') return SharedColors.red;
    return const Color.fromARGB(255, 74, 74, 82);
  }

  @override
  Widget build(BuildContext context) {
    final int todayMedicines = missedMedicines + takenMedicines;
    double progress = takenMedicines / todayMedicines;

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
                        Center(
                          child: SizedBox(
                            height: 130,
                            width: 130,
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                SizedBox(
                                  height: 130,
                                  width: 130,
                                  child: CircularProgressIndicator(
                                    value: progress,
                                    strokeWidth: 12,
                                    strokeCap: StrokeCap.round,
                                    backgroundColor: SharedColors.red
                                        .withOpacity(0.1),
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      SharedColors.red,
                                    ),
                                  ),
                                ),
                                Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      "${(progress * 100).round()}%",
                                      style: TextStyle(
                                        fontSize: 28,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black,
                                      ),
                                    ),
                                    Text(
                                      "doses",
                                      style: TextStyle(
                                        fontSize: 15,
                                        color: SharedColors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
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
              Container(
                padding: EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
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
                  children: [
                    for (int i = 0; i < todayList.length; i++)
                      Column(
                        children: [
                          Row(
                            children: [
                              Container(
                                alignment: Alignment.center,
                                height: 44,
                                width: 44,
                                decoration: BoxDecoration(
                                  color: chooseColor(todayList[i]['status']),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  LucideIcons.pill,
                                  color: chooseMain(todayList[i]['status']),
                                ),
                              ),
                              SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "${todayList[i]['name']} · ${todayList[i]['dosage']} ${todayList[i]['unit']}",
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        color: SharedColors.black,
                                      ),
                                    ),
                                    SizedBox(height: 4),
                                    Row(
                                      children: [
                                        Text(
                                          todayList[i]['day_time'],
                                          style: TextStyle(
                                            fontSize: 13,
                                            color: SharedColors.grey,
                                          ),
                                        ),
                                        SizedBox(width: 8),
                                        Container(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 6,
                                            vertical: 3,
                                          ),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(8),
                                            color: chooseColor(todayList[i]['status']),
                                          ),
                                          child: Text(
                                            todayList[i]['status'],
                                            style: TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.w600,
                                              color: chooseMain(todayList[i]['status']),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: 8),
                              if (todayList[i]['status'] != 'Taken')
                                ElevatedButton(
                                  onPressed: () {
                                    setState(() {
                                      // إذا كانت Missed ننقص من missed، وفي كل الأحوال نزيد taken
                                      if (todayList[i]['status'] == 'Missed' &&
                                          missedMedicines > 0) {
                                        missedMedicines--;
                                      }
                                      takenMedicines++;
                                      todayList[i]['status'] = 'Taken';
                                    });
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: SharedColors.red,
                                    foregroundColor: Colors.white,
                                  ),
                                  child: Row(
                                    children: [
                                      Icon(Icons.done, color: Colors.white),
                                      SizedBox(width: 6),
                                      Text(
                                        'Mark as Taken',
                                        style: TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              else
                                Container(
                                  height: 38,
                                  width: 38,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: SharedColors.greenless,
                                  ),
                                  child: Icon(Icons.done, color: SharedColors.green),
                                ),
                            ],
                          ),
                          if (i != todayList.length - 1)
                            Divider(
                              color: Color.fromARGB(255, 238, 238, 242),
                              thickness: 1,
                              height: 28,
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
              SizedBox(height: 20),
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
                  buildHealthTracking(
                    "Blood Pressure",
                    "mmHg",
                    DateTime.now(),
                    130,
                    80,
                  ),
                  buildHealthTracking("Heart Rate", "bpm", DateTime.now(), 70),
                ],
              ),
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
]) {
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
                  color: SharedColors.redless,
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
                child: Icon(Icons.add),
              ),
            ],
          ),
          SizedBox(height: 10),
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
          SizedBox(height: 10),
          Text(
            "today  ${date.hour % 12 == 0 ? 12 : date.hour % 12}:${date.minute.toString().padLeft(2, '0')} ${date.hour >= 12 ? 'PM' : 'AM'}",
            style: TextStyle(fontSize: 15, color: SharedColors.grey),
          ),
        ],
      ),
    ),
  );
}