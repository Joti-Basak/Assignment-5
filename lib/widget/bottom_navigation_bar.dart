import 'package:flutter/material.dart';
import 'package:tasbih_counter_app/conts/app_text_style.dart';

import '../Screen/tasbih_counter_page.dart';

class BottomNavExample extends StatefulWidget {
  @override
  _BottomNavExampleState createState() => _BottomNavExampleState();
}

class _BottomNavExampleState extends State<BottomNavExample> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    Center(child: TasbihCounterPage()),
    Center(child: Text("Calender", style: TextStyle(fontSize: 24))),
    Center(child: Text("Shedule", style: TextStyle(fontSize: 24))),
    Center(child: Text("Setting", style: TextStyle(fontSize: 24))),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Color(0xFF764CA5),

        currentIndex: _currentIndex,
        selectedLabelStyle: AppTextStyle.bottomNav,
        unselectedLabelStyle: AppTextStyle.bottomNav,
        selectedItemColor: Colors.white,
        unselectedItemColor: Color(0xFFF5F5F5),
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month_outlined),
            label: "Calender",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.schedule_outlined),
            label: "Shedule",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings_outlined),
            label: "Setting",
          ),
        ],
      ),
    );
  }
}
