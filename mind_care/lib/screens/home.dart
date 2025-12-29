import 'package:flutter/material.dart';
import 'package:mind_care/screens/calendar_screen.dart';
import 'package:mind_care/screens/calendar_state.dart';
import 'package:mind_care/screens/entry.dart';
import 'package:mind_care/screens/entry_act.dart';
import 'package:mind_care/screens/analytics.dart';
import 'package:mind_care/screens/notes.dart';
import 'package:mind_care/screens/profile.dart';
import 'package:mind_care/screens/relaxation_screen1.dart';

class Home extends StatefulWidget {
  final String userName;

  const Home({super.key, required this.userName});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    String avatarLetter = widget.userName.isNotEmpty
        ? widget.userName[0].toUpperCase()
        : "U";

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
              color: Colors.black.withAlpha(1),
              blurRadius: 8,
              spreadRadius: 1,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: child,
      );
    }

    Widget viewAllButton1() {
      return Align(
        alignment: Alignment.bottomRight,
        child: TextButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const Entry(selectedEmoji: null),
              ),
            );
          },
          style: TextButton.styleFrom(foregroundColor: Colors.blue),
          child: const Text(
            "View All",
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
        ),
      );
    }

    Widget viewAllButton2() {
      return Align(
        alignment: Alignment.bottomRight,
        child: TextButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>
                    Relaxation1(currentIndex: 0, userName: widget.userName),
              ),
            );
          },
          style: TextButton.styleFrom(foregroundColor: Colors.blue),
          child: const Text(
            "View All",
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
        ),
      );
    }

    Widget viewAllButton3() {
      return Align(
        alignment: Alignment.bottomRight,
        child: TextButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const Calendar()),
            );
          },
          style: TextButton.styleFrom(foregroundColor: Colors.blue),
          child: const Text(
            "View All",
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF3F8FF),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            const SizedBox(height: 50),

            // Header
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: Colors.blue,
                  child: Text(
                    avatarLetter,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  widget.userName,
                  style: const TextStyle(
                    color: Colors.black87,
                    fontWeight: FontWeight.bold,
                    fontSize: 25,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            buildCard(
              child: const Text(
                "How are you feeling today?",
                style: TextStyle(color: Colors.black87, fontSize: 16),
              ),
            ),

            buildCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Entry",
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
                  viewAllButton1(),
                ],
              ),
            ),

            buildCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Relaxation Tools",
                    style: TextStyle(
                      color: Colors.black87,
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "Breathing Guides • Mindfulness Tips • Short Meditation • Motivational Quotes",
                    style: TextStyle(color: Colors.black54, fontSize: 16),
                  ),
                  viewAllButton2(),
                ],
              ),
            ),

            ValueListenableBuilder<DateTime>(
              valueListenable: selectedDate,
              builder: (context, date, _) {
                return buildWeekCalendar(date, viewAllButton3());
              },
            ),
          ],
        ),
      ),

      // ✅ Bottom Navigation Bar (working & highlighted)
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
            case 0:
              // Already on Home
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

            case 3:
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

/* ===================== SUPPORTING WIDGETS ===================== */

Widget buildWeekCalendar(DateTime selectedDate, Widget viewAllButton) {
  DateTime startOfWeek = selectedDate.subtract(
    Duration(days: selectedDate.weekday % 7),
  );

  List<Widget> dayCards = List.generate(7, (index) {
    DateTime day = startOfWeek.add(Duration(days: index));
    bool isSelected =
        day.day == selectedDate.day &&
        day.month == selectedDate.month &&
        day.year == selectedDate.year;

    return Column(
      children: [
        Container(
          width: 40,
          padding: const EdgeInsets.symmetric(vertical: 5),
          decoration: BoxDecoration(
            color: isSelected ? Colors.blue : Colors.grey[200],
            borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
          ),
          alignment: Alignment.center,
          child: Text(
            ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"][day.weekday % 7],
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.black87,
              fontSize: 12,
            ),
          ),
        ),
        Container(
          width: 40,
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: const BorderRadius.vertical(
              bottom: Radius.circular(8),
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            day.day.toString(),
            style: TextStyle(
              color: isSelected ? Colors.blue : Colors.black,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ],
    );
  });

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text(
        "Calendar",
        style: TextStyle(
          color: Colors.black87,
          fontWeight: FontWeight.bold,
          fontSize: 20,
        ),
      ),
      const SizedBox(height: 8),
      Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: dayCards),
      const SizedBox(height: 8),
      viewAllButton,
    ],
  );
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
      onTapDown: (_) => setState(() => scale = 1.2),
      onTapUp: (_) {
        setState(() => scale = 1.0);
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => Entry(selectedEmoji: widget.emoji)),
        );
      },

      onTapCancel: () => setState(() => scale = 1.0),
      child: AnimatedScale(
        scale: scale,
        duration: const Duration(milliseconds: 150),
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
