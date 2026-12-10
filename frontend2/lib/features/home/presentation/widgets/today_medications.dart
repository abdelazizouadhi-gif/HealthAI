import 'package:flutter/material.dart';
import 'package:frontend2/core/theme/shared.dart';

class TodayMedications extends StatelessWidget {
  const TodayMedications({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Today's Medications",
              style: TextStyle(fontSize: 15, color: SharedColors.black, fontWeight: FontWeight.bold),
            ),
            GestureDetector(
              onTap: () {},
              child: Text(
                "View All Medications",
                style: TextStyle(fontSize: 15, color: SharedColors.red, fontWeight: FontWeight.bold),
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
              for (int i = 0; i < children.length; i++)
                Column(
                  children: [
                    children[i],
                    if (i != children.length - 1)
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
      ],
    );
  }
}
