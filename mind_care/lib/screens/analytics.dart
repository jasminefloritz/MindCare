import 'package:flutter/material.dart';
import 'package:mind_care/screens/home.dart';
import 'package:mind_care/screens/notes.dart';
import 'package:mind_care/screens/profile.dart';

class Analytics extends StatefulWidget {
  final String userName; // <-- add userName

  const Analytics({super.key, required this.userName});

  @override
  State<Analytics> createState() => _AnalyticsState();
}

class _AnalyticsState extends State<Analytics> {
  final int _currentIndex = 1; // Analytics tab

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F8FF),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: const [
            SizedBox(height: 50),

            // 🔹 PUT ANALYTICS CONTENT HERE 🔹
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        backgroundColor: Colors.white,
        unselectedItemColor: Colors.black54,
        selectedItemColor: Colors.blue,
        iconSize: 25,
        selectedFontSize: 16,
        unselectedFontSize: 16,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          if (index == _currentIndex) return;

          switch (index) {
            case 0: // Home
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) => Home(userName: widget.userName),
                ),
              );
              break;

            case 2: // Notes
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) => Notes(userName: widget.userName),
                ),
              );
              break;

            case 3: // Profile
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) => Profile(userName: widget.userName),
                ),
              );
              break;
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: "Analytics",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.note), label: "Notes"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
