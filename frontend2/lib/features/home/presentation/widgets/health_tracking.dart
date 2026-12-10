import 'package:flutter/material.dart';
import 'package:frontend2/core/theme/shared.dart';

class HealthTracking extends StatelessWidget {
  const HealthTracking({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Health Tracking",
              style: TextStyle(fontSize: 15, color: SharedColors.black, fontWeight: FontWeight.bold),
            ),
            GestureDetector(
              onTap: () {},
              child: Text(
                "+ Add reading",
                style: TextStyle(fontSize: 15, color: SharedColors.red, fontWeight: FontWeight.bold),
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
          children: children,
        ),
      ],
    );
  }
}
