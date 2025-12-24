import 'package:flutter/material.dart';
import 'package:mind_care/screens/home.dart';
import 'package:mind_care/screens/analytics.dart';
import 'package:mind_care/screens/notes.dart';

class Profile extends StatefulWidget {
  final String userName;

  const Profile({super.key, required this.userName});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  final int _currentIndex = 3; // Profile tab

  @override
  Widget build(BuildContext context) {
    String avatarLetter = widget.userName.isNotEmpty
        ? widget.userName[0].toUpperCase()
        : "U";

    Widget buildOption(String title, VoidCallback onTap) {
      return ListTile(
        title: Text(
          title,
          style: const TextStyle(color: Colors.white, fontSize: 16),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          color: Colors.white,
          size: 16,
        ),
        onTap: onTap,
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF3F8FF),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            const SizedBox(height: 50),

            // Profile picture + name
            CircleAvatar(
              radius: 40,
              backgroundColor: Colors.blue,
              child: Text(
                avatarLetter,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Center(
              child: Column(
                children: [
                  Text(
                    widget.userName,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  TextButton(
                    onPressed: () {
                      // Add your edit profile action here
                    },
                    child: const Text(
                      "Edit your profile ✏️", // emoji after the text
                      style: TextStyle(color: Colors.black87, fontSize: 14),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),

            // Options
            Container(
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  buildOption("Theme", () {}),
                  const Divider(color: Colors.white24, height: 1),
                  buildOption("Languages", () {}),
                  const Divider(color: Colors.white24, height: 1),
                  buildOption("Help & Support", () {}),
                  const Divider(color: Colors.white24, height: 1),
                  buildOption("Privacy Policy", () {}),
                  const Divider(color: Colors.white24, height: 1),
                  buildOption("Connect with Us", () {}),
                ],
              ),
            ),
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

            case 1: // Analytics
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) => Analytics(userName: widget.userName),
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
