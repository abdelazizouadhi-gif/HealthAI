import 'package:flutter/material.dart';
import 'package:frontend2/core/theme/shared.dart';
import 'package:lucide_icons_lite/lucide_icons_lite.dart';

class HealthTrackingCard extends StatelessWidget {
  const HealthTrackingCard({
    super.key,
    required this.type,
    required this.unit,
    required this.date,
    required this.value1,
    this.value2,
  });

  final String type;
  final String unit;
  final DateTime date;
  final double value1;
  final double? value2;

  @override
  Widget build(BuildContext context) {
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
                  decoration: BoxDecoration(color: SharedColors.redless, shape: BoxShape.circle),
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
                  style: TextStyle(fontSize: 20, color: SharedColors.black, fontWeight: FontWeight.bold),
                ),
                Text(unit, style: TextStyle(fontSize: 15, color: SharedColors.grey)),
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
}
