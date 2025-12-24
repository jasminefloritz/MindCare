import 'package:flutter/material.dart';
import 'package:mind_care/screens/home.dart';
import 'package:mind_care/screens/analytics.dart';
import 'package:mind_care/screens/profile.dart';

class Notes extends StatefulWidget {
  final String userName; // <-- userName parameter

  const Notes({super.key, required this.userName});

  @override
  State<Notes> createState() => _NotesState();
}

class _NotesState extends State<Notes> {
  final int _currentIndex = 2; // Notes tab

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Journal Entries'),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        titleTextStyle: const TextStyle(
          color: Colors.black,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      backgroundColor: const Color(0xFFF3F8FF),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: const [
            SizedBox(height: 300),
            Center(
              child: Text(
                'Write your first entry.Tap + to start journaling.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.black45, fontSize: 20),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: Column(
        mainAxisSize:
            MainAxisSize.min, // Keeps the column tight around the button/text
        children: [
          FloatingActionButton(
            onPressed: () {
              // Add your navigation to the entry editor here
            },
            backgroundColor: Colors.blue,
            shape: const CircleBorder(), // Forces the circular shape
            child: const Icon(Icons.add, size: 40, color: Colors.white),
          ),
          const SizedBox(height: 8), // Space between button and label
          const Text(
            "Write journal",
            style: TextStyle(color: Colors.blue, fontSize: 14),
          ),
        ],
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

            case 1: // Analytics
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) => Analytics(userName: widget.userName),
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
