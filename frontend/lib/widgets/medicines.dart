import 'package:flutter/material.dart';
import 'package:frontend/widgets/dailyMed.dart';
import 'package:frontend/widgets/allMedication.dart';
import 'package:frontend/shared.dart';
import 'package:frontend/widgets/AddMedicines.dart';

class Medicines extends StatefulWidget {
  Medicines({super.key});

  @override
  State<Medicines> createState() => _MedicinesState();
}

class _MedicinesState extends State<Medicines> {
  bool search = true;
  bool todaySchedule = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SharedColors.whitegeneral,
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(20, 28, 20, 0),
            child: Column(
              children: [
                upBar,
                SizedBox(height: 20),
                Visibility(
                  visible: !search,
                  child: Padding(
                    padding: EdgeInsets.only(bottom: 16),
                    child: searchField,
                  ),
                ),
                switchBar,
              ],
            ),
          ),
          Expanded(
            child: Stack(
              fit: StackFit.expand,
              children: [
                Visibility(
                  visible: todaySchedule,
                  maintainState: true,
                  child: DailyMedicines(),
                ),
                Visibility(
                  visible: !todaySchedule,
                  maintainState: true,
                  child: AllMedications(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget get switchBar => Container(
    padding: EdgeInsets.all(4),
    decoration: BoxDecoration(
      color: const Color.fromARGB(255, 236, 236, 239),
      borderRadius: BorderRadius.circular(26),
    ),
    child: Row(
      children: [
        switchItem("Today's schedule", true),
        switchItem("All medications (${allMedicinesData.length})", false),
      ],
    ),
  );

  Widget switchItem(String title, bool isToday) {
    bool selected = todaySchedule == isToday;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            todaySchedule = isToday;
          });
        },
        child: Container(
          alignment: Alignment.center,
          padding: EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: selected ? SharedColors.whitspecial : Colors.transparent,
            borderRadius: BorderRadius.circular(22),
            boxShadow: selected
                ? [
                    BoxShadow(
                      color: Color(0x140F172A),
                      blurRadius: 6,
                      offset: Offset(0, 2),
                    ),
                  ]
                : [],
          ),
          child: Text(
            title,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: selected ? SharedColors.red : SharedColors.grey,
            ),
          ),
        ),
      ),
    );
  }

  Widget get upBar => Row(
    children: [
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'My Medications',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          Text(
            'Stay on track with your treatment.',
            style: TextStyle(
              fontSize: 14,
              color: SharedColors.grey,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
      Expanded(child: SizedBox()),
      Visibility(
        visible: search,
        child: Container(
          height: 45,
          width: 45,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(60),
            color: SharedColors.whitspecial,
          ),
          child: IconButton(
            onPressed: () {
              setState(() {
                search = !search;
              });
            },
            icon: Icon(Icons.search),
          ),
        ),
      ),
      Visibility(
        visible: !search,
        child: Container(
          height: 45,
          width: 45,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(60),
            color: SharedColors.whitspecial,
          ),
          child: IconButton(
            onPressed: () {
              setState(() {
                search = !search;
              });
            },
            icon: Icon(Icons.close),
          ),
        ),
      ),
      SizedBox(width: 8),
      Container(
        height: 42,
        width: 42,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(60),
          color: SharedColors.red,
        ),
        child: IconButton(
          onPressed: () {
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              backgroundColor: Colors.white,
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              builder: (context) {
                return SizedBox(
                  height: MediaQuery.of(context).size.height * 0.85,
                  child: Addmedicines(),
                );
              },
            );
          },

          icon: Icon(Icons.add, color: SharedColors.whitspecial),
        ),
      ),
    ],
  );

  Widget get searchField => TextField(
    decoration: InputDecoration(
      hintText: 'search for medicine',
      border: OutlineInputBorder(
        borderSide: BorderSide(
          color: const Color.fromARGB(255, 220, 27, 56),
          width: 1,
          style: BorderStyle.solid,
        ),
        borderRadius: BorderRadius.circular(18),
      ),
    ),
  );
}
