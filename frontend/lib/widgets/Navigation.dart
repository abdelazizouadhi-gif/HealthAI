import 'package:flutter/material.dart';
import 'package:lucide_icons_lite/lucide_icons_lite.dart';
import 'package:frontend/shared.dart';
import 'package:frontend/widgets/profile.dart';
// TODO: import the other screens when they are ready
// import 'package:frontend/widgets/home.dart';
import 'package:frontend/widgets/medicines.dart';
// import 'package:frontend/widgets/ai_assistant.dart';
// import 'package:frontend/widgets/analytics.dart';

class Navigation extends StatefulWidget {
  const Navigation({super.key});

  @override
  State<Navigation> createState() => _NavigationState();
}

class _NavigationState extends State<Navigation> {
  
  int currentIndex = 0;


  final List<Widget> screens = [
    
    const Center(child: Text('Home')), // remove this line when Home is ready

  
    Medicines() ,

   
    const Center(child: Text('AI Assistant')), // remove this line when AI Assistant is ready

  
    const Center(child: Text('Analytics')), // remove this line when Analytics is ready

    const Profile(),
  ];


  void changeTab(int index) {
    setState(() {
      currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SharedColors.whitegeneral,
      body: screens[currentIndex],
      bottomNavigationBar: Container(
        height: 90,
        decoration: const BoxDecoration(
          color: SharedColors.whitspecial,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
          boxShadow: [
            BoxShadow(color: Colors.black12, blurRadius: 10),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            navItem(LucideIcons.house, 'Home', 0),
            navItem(LucideIcons.pill, 'Meds', 1),
            aiButton(),
            navItem(LucideIcons.chartColumn, 'Analytics', 3),
            navItem(LucideIcons.user, 'Profile', 4),
          ],
        ),
      ),
    );
  }


  Widget navItem(IconData icon, String label, int index) {
   
    Color color = currentIndex == index ? SharedColors.red : SharedColors.grey;

    return GestureDetector(
      onTap: () => changeTab(index),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 26),
          const SizedBox(height: 6),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 13,
              fontWeight: currentIndex == index ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  Widget aiButton() {
    return GestureDetector(
      onTap: () => changeTab(2),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
        
          Transform.translate(
            offset: const Offset(0, -20),
            child: Container(
              width: 65,
              height: 65,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [SharedColors.red, SharedColors.redMore],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: SharedColors.whitspecial, width: 3),
                boxShadow: const [
                  BoxShadow(color: Colors.black26, blurRadius: 8, offset: Offset(0, 4)),
                ],
              ),
              child: const Icon(LucideIcons.sparkles, color: SharedColors.whitspecial, size: 30),
            ),
          ),
          Transform.translate(
            offset: const Offset(0, -14),
            child: Text(
              'AI Assistant',
              style: TextStyle(
                color: currentIndex == 2 ? SharedColors.red : SharedColors.grey,
                fontSize: 13,
                fontWeight: currentIndex == 2 ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
