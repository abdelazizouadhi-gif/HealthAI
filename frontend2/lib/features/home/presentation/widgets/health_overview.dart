import 'package:flutter/material.dart';
import 'package:frontend2/core/theme/shared.dart';

class HealthOverview extends StatelessWidget {
  const HealthOverview({
    super.key,
    required this.takenMedicines,
    required this.missedMedicines,
    required this.medicinesNumberInWeek,
  });

  final int takenMedicines;
  final int missedMedicines;
  final int medicinesNumberInWeek;

  @override
  Widget build(BuildContext context) {
    final int todayMedicines = missedMedicines + takenMedicines;
    double progress = takenMedicines / todayMedicines;

    return Container(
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
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: SharedColors.black),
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
                          backgroundColor: SharedColors.red.withOpacity(0.1),
                          valueColor: AlwaysStoppedAnimation<Color>(SharedColors.red),
                        ),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "${(progress * 100).round()}%",
                            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.black),
                          ),
                          Text("doses", style: TextStyle(fontSize: 15, color: SharedColors.grey)),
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
                  Text("Measurements · 7 days", style: TextStyle(fontSize: 15, color: SharedColors.grey)),
                  Text(
                    "$medicinesNumberInWeek",
                    style: TextStyle(fontSize: 17, color: SharedColors.black, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 20),
                  Text("Status", style: TextStyle(fontSize: 15, color: SharedColors.grey)),
                  status(missedMedicines),
                ],
              ),
            ],
          ),
        ],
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
            decoration: BoxDecoration(color: Colors.red, shape: BoxShape.circle),
          ),
          Text(
            "  $missed_Medicines dose need attention",
            style: TextStyle(fontSize: 15, color: SharedColors.black, fontWeight: FontWeight.bold),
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
            decoration: BoxDecoration(color: Colors.green, shape: BoxShape.circle),
          ),
          Text(
            "  On track today",
            style: TextStyle(fontSize: 15, color: SharedColors.black, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
