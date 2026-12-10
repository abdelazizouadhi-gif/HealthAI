import 'package:flutter/material.dart';
import 'package:frontend2/core/theme/shared.dart';
import 'package:lucide_icons_lite/lucide_icons_lite.dart';

class MedicationItem extends StatelessWidget {
  const MedicationItem({
    super.key,
    required this.name,
    required this.dosage,
    required this.unit,
    required this.dayTime,
    required this.status,
    required this.onTaken,
  });

  final String name;
  final int dosage;
  final String unit;
  final String dayTime;
  final String status;
  final VoidCallback onTaken;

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
    return Row(
      children: [
        Container(
          alignment: Alignment.center,
          height: 44,
          width: 44,
          decoration: BoxDecoration(color: chooseColor(status), shape: BoxShape.circle),
          child: Icon(LucideIcons.pill, color: chooseMain(status)),
        ),
        SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "$name · $dosage $unit",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: SharedColors.black),
              ),
              SizedBox(height: 4),
              Row(
                children: [
                  Text(dayTime, style: TextStyle(fontSize: 13, color: SharedColors.grey)),
                  SizedBox(width: 8),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: chooseColor(status),
                    ),
                    child: Text(
                      status,
                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: chooseMain(status)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(width: 8),
        if (status != 'Taken')
          ElevatedButton(
            onPressed: onTaken,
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
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.white),
                ),
              ],
            ),
          )
        else
          Container(
            height: 38,
            width: 38,
            decoration: BoxDecoration(shape: BoxShape.circle, color: SharedColors.greenless),
            child: Icon(Icons.done, color: SharedColors.green),
          ),
      ],
    );
  }
}
