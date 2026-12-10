import 'package:flutter/material.dart';
import 'package:frontend2/core/theme/shared.dart';
import '../widgets/health_overview.dart';
import '../widgets/health_tracking.dart';
import '../widgets/health_tracking_card.dart';
import '../widgets/home_header.dart';
import '../widgets/medication_item.dart';
import '../widgets/today_medications.dart';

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SharedColors.whitegeneral,
      body: Padding(
        padding: EdgeInsets.all(28),
        child: SingleChildScrollView(
          child: Column(
            children: [
              HomeHeader(username: _username),
              SizedBox(height: 40),
              HealthOverview(
                takenMedicines: takenMedicines,
                missedMedicines: missedMedicines,
                medicinesNumberInWeek: MedicinesNumberInWeek,
              ),
              SizedBox(height: 20),
              TodayMedications(
                children: [
                  for (int i = 0; i < todayList.length; i++)
                    MedicationItem(
                      name: todayList[i]['name'],
                      dosage: todayList[i]['dosage'],
                      unit: todayList[i]['unit'],
                      dayTime: todayList[i]['day_time'],
                      status: todayList[i]['status'],
                      onTaken: () {
                        setState(() {
                          if (todayList[i]['status'] == 'Missed' && missedMedicines > 0) {
                            missedMedicines--;
                          }
                          takenMedicines++;
                          todayList[i]['status'] = 'Taken';
                        });
                      },
                    ),
                ],
              ),
              SizedBox(height: 20),
              HealthTracking(
                children: [
                  HealthTrackingCard(type: "Weight", unit: "kg", date: DateTime.now(), value1: 78.5),
                  HealthTrackingCard(type: "Glucose", unit: "mg/dL", date: DateTime.now(), value1: 90),
                  HealthTrackingCard(
                    type: "Blood Pressure",
                    unit: "mmHg",
                    date: DateTime.now(),
                    value1: 130,
                    value2: 80,
                  ),
                  HealthTrackingCard(type: "Heart Rate", unit: "bpm", date: DateTime.now(), value1: 70),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
