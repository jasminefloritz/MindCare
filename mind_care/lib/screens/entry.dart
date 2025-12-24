import 'package:flutter/material.dart';

class Entry extends StatelessWidget {
  const Entry({super.key});

  @override
  Widget build(BuildContext context) {
    Widget buildCard({required Widget child}) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        margin: const EdgeInsets.only(bottom: 20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1), // slightly darker shadow
              blurRadius: 8, // more blur for depth
              spreadRadius: 1, // slightly spread
              offset: const Offset(0, 4), // vertical offset
            ),
          ],
        ),
        child: child,
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF3F8FF), // light blue background
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            const SizedBox(height: 50),
            // Header
            Row(children: [
               
              ],
            ),
            const SizedBox(height: 20),

            // Cards
            buildCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Entry",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.black87,
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                  const Text(
                    "Quick Mood Check-In",
                    style: TextStyle(color: Colors.black54, fontSize: 16),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: const [
                      EmojiChoice(emoji: "😄", label: "Estatic"),
                      EmojiChoice(emoji: "🙂", label: "Good"),
                      EmojiChoice(emoji: "😐", label: "Usual"),
                      EmojiChoice(emoji: "😟", label: "Bad"),
                      EmojiChoice(emoji: "😢", label: "Horrible"),
                    ],
                  ),

                  const SizedBox(height: 12),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white, // standard white nav bar
        unselectedItemColor: Colors.black54,
        selectedItemColor: Colors.blue, // Entry icon/text in blue when selected
        iconSize: 25, // smaller icon size
        selectedFontSize: 16, // smaller font
        unselectedFontSize: 16, // uniform font size
        type: BottomNavigationBarType.fixed, // ensures all items visible
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Entry"),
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

class EmojiChoice extends StatefulWidget {
  final String emoji;
  final String label;
  const EmojiChoice({super.key, required this.emoji, required this.label});

  @override
  State<EmojiChoice> createState() => _EmojiChoiceState();
}

class _EmojiChoiceState extends State<EmojiChoice> {
  double scale = 1.0;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) {
        setState(() {
          scale = 1.2; // grow slightly when tapped
        });
      },
      onTapUp: (_) {
        setState(() {
          scale = 1.0; // return to normal
        });
      },
      onTapCancel: () {
        setState(() {
          scale = 1.0;
        });
      },
      child: AnimatedScale(
        scale: scale,
        duration: const Duration(milliseconds: 150),
        curve: Curves.easeOut,
        child: Column(
          children: [
            Text(widget.emoji, style: const TextStyle(fontSize: 32)),
            const SizedBox(height: 4),
            Text(
              widget.label,
              style: const TextStyle(color: Colors.black54, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}
