import 'package:flutter/material.dart';
import 'package:frontend/shared.dart';
import 'package:lucide_icons_lite/lucide_icons_lite.dart';

class Addmedicines extends StatefulWidget {
  const Addmedicines({super.key});

  @override
  State<Addmedicines> createState() => _Addmedicines();
}

class _Addmedicines extends State<Addmedicines> {
  String selectedType = "Tablet";
  String selectedFrequency = "Once daily";
  List<String> types = [
    "Tablet",
    "Capsule",
    "Liquid",
    "Injection",
    "Inhaler",
    "Drops",
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Add Medication ",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      "It will be added to your daily schedule.",
                      style: TextStyle(fontSize: 15, color: SharedColors.grey),
                    ),
                  ],
                ),
                Container(
                  height: 30,
                  width: 30,
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 238, 238, 238),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.close, size: 20),
                ),
              ],
            ),
            SizedBox(height: 20),
            SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Medication name",
                    style: TextStyle(
                      fontSize: 15,
                      color: SharedColors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    decoration: InputDecoration(
                      contentPadding: EdgeInsets.all(20),
                      hintText: "eg. Matfromin",
                      hintStyle: TextStyle(
                        fontSize: 15,
                        color: SharedColors.grey,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide(color: SharedColors.grey),
                      ),

                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide(
                          color: SharedColors.red,
                          width: 0.5,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        flex: 3,

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            Text(
                              "  Dosage",
                              style: TextStyle(
                                fontSize: 15,
                                color: SharedColors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 10),
                            TextFormField(
                              decoration: InputDecoration(
                                contentPadding: EdgeInsets.all(20),
                                hintText: "500",
                                hintStyle: TextStyle(
                                  fontSize: 17,
                                  color: SharedColors.grey,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(30),
                                  borderSide: BorderSide(
                                    color: SharedColors.grey,
                                  ),
                                ),

                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(30),
                                  borderSide: BorderSide(
                                    color: SharedColors.red,
                                    width: 0.5,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 20),
                      Expanded(
                        flex: 1,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "  Unit",
                              style: TextStyle(
                                fontSize: 15,
                                color: SharedColors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 10),
                            TextFormField(
                              decoration: InputDecoration(
                                contentPadding: EdgeInsets.all(20),
                                hintText: "500",
                                hintStyle: TextStyle(
                                  fontSize: 15,
                                  color: SharedColors.grey,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(30),
                                  borderSide: BorderSide(
                                    color: SharedColors.grey,
                                  ),
                                ),

                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(30),
                                  borderSide: BorderSide(
                                    color: SharedColors.red,
                                    width: 0.5,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  Text(
                    "  Form",
                    style: TextStyle(
                      fontSize: 15,
                      color: SharedColors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedType = "Tablet";
                            });
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 10,
                            ),
                            child: Text(
                              "Tablet",
                              style: TextStyle(
                                color: selectedType == "Tablet"
                                    ? Colors.white
                                    : Colors.black,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            decoration: BoxDecoration(
                              color: selectedType == "Tablet"
                                  ? SharedColors.red
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(color: SharedColors.grey),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedType = "Capsule";
                            });
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 10,
                            ),
                            child: Text(
                              "Capsule",
                              style: TextStyle(
                                color: selectedType == "Capsule"
                                    ? Colors.white
                                    : Colors.black,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            decoration: BoxDecoration(
                              color: selectedType == "Capsule"
                                  ? SharedColors.red
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(color: SharedColors.grey),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 10),

                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedType = "Liquid";
                            });
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 10,
                            ),
                            child: Text(
                              "Liquid",
                              style: TextStyle(
                                color: selectedType == "Liquid"
                                    ? Colors.white
                                    : Colors.black,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            decoration: BoxDecoration(
                              color: selectedType == "Liquid"
                                  ? SharedColors.red
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(color: SharedColors.grey),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 10),

                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedType = "Injection";
                            });
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 10,
                            ),
                            child: Text(
                              "Injection",
                              style: TextStyle(
                                color: selectedType == "Injection"
                                    ? Colors.white
                                    : Colors.black,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            decoration: BoxDecoration(
                              color: selectedType == "Injection"
                                  ? SharedColors.red
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(color: SharedColors.grey),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedType = "Inhaler";
                            });
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 10,
                            ),
                            child: Text(
                              "Inhaler",
                              style: TextStyle(
                                color: selectedType == "Inhaler"
                                    ? Colors.white
                                    : Colors.black,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            decoration: BoxDecoration(
                              color: selectedType == "Inhaler"
                                  ? SharedColors.red
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(color: SharedColors.grey),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedType = "Drops";
                            });
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 10,
                            ),
                            child: Text(
                              "Drops",
                              style: TextStyle(
                                color: selectedType == "Drops"
                                    ? Colors.white
                                    : Colors.black,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            decoration: BoxDecoration(
                              color: selectedType == "Drops"
                                  ? SharedColors.red
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(color: SharedColors.grey),
                            ),
                          ),
                        ),
                      ),
                      Expanded(flex: 1, child: SizedBox()),

                      Expanded(flex: 1, child: SizedBox()),
                    ],
                  ),
                  SizedBox(height: 30),
                  Text(
                    "  Frequency",
                    style: TextStyle(
                      fontSize: 15,
                      color: SharedColors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 15),
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedFrequency = "Once daily";
                            });
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 10,
                            ),
                            child: Text(
                              "Once daily",
                              style: TextStyle(
                                color: selectedFrequency == "Once daily"
                                    ? Colors.white
                                    : Colors.black,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            decoration: BoxDecoration(
                              color: selectedFrequency == "Once daily"
                                  ? SharedColors.red
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(color: SharedColors.grey),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedFrequency = "Twice daily";
                            });
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 10,
                            ),
                            child: Text(
                              "Twice daily",
                              style: TextStyle(
                                color: selectedFrequency == "Twice daily"
                                    ? Colors.white
                                    : Colors.black,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            decoration: BoxDecoration(
                              color: selectedFrequency == "Twice daily"
                                  ? SharedColors.red
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(color: SharedColors.grey),
                            ),
                          ),
                        ),
                      ),
                      Expanded(flex: 1, child: SizedBox()),
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedFrequency = "Three times daily";
                            });
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(vertical: 10),
                            child: Text(
                              "Three times daily",
                              style: TextStyle(
                                color: selectedFrequency == "Three times daily"
                                    ? Colors.white
                                    : Colors.black,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            decoration: BoxDecoration(
                              color: selectedFrequency == "Three times daily"
                                  ? SharedColors.red
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(color: SharedColors.grey),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedFrequency = "Custom";
                            });
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 10,
                            ),
                            child: Text(
                              "Custom",
                              style: TextStyle(
                                color: selectedFrequency == "Custom"
                                    ? Colors.white
                                    : Colors.black,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            decoration: BoxDecoration(
                              color: selectedFrequency == "Custom"
                                  ? SharedColors.red
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(color: SharedColors.grey),
                            ),
                          ),
                        ),
                      ),
                      Expanded(flex: 1, child: SizedBox()),
                    ],
                  ),
                  SizedBox(height: 30),
                  Text(
                    "  Frequency",
                    style: TextStyle(
                      fontSize: 15,
                      color: SharedColors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 15),
                  TextFormField(
                    readOnly: true,
                    onTap: () async {
                      TimeOfDay? time = await showTimePicker(
                        context: context,
                        initialTime: TimeOfDay(hour: 8, minute: 0),
                      );
                    },
                    decoration: InputDecoration(
                      contentPadding: EdgeInsets.all(20),
                      hintText: "8:00 AM",
                      hintStyle: TextStyle(
                        fontSize: 15,
                        color: SharedColors.grey,
                      ),
                      suffixIcon: Icon(
                        Icons.access_time,
                        color: SharedColors.grey,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide(color: SharedColors.grey),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide(
                          color: SharedColors.red,
                          width: 0.5,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
