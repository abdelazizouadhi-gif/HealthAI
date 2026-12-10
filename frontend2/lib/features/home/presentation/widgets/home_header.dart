import 'package:flutter/material.dart';
import 'package:frontend2/core/theme/shared.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key, required this.username});

  final String username;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          height: 50,
          width: 50,
          decoration: BoxDecoration(color: SharedColors.redless, shape: BoxShape.circle),
          child: Align(
            alignment: Alignment.center,
            child: Text(
              "AM",
              style: TextStyle(color: SharedColors.red, fontSize: 20, fontWeight: FontWeight.bold),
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
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: SharedColors.black),
                ),
                Text(
                  username,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: SharedColors.black),
                ),
              ],
            ),
            Text(
              "Let's take care of your health today.",
              style: TextStyle(fontSize: 19, color: SharedColors.grey),
            ),
          ],
        ),
      ],
    );
  }
}
