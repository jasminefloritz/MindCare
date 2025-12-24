import 'package:flutter/material.dart';
import 'package:mind_care/screens/home.dart';
import 'package:mind_care/screens/analytics.dart';
import 'package:mind_care/screens/notes.dart';
import 'package:mind_care/screens/profile.dart';

class Relaxation1 extends StatefulWidget {
  final int currentIndex;
  final String userName;

  const Relaxation1({
    super.key,
    required this.currentIndex,
    required this.userName,
  });

  @override
  State<Relaxation1> createState() => _Relaxation1State();
}

class _Relaxation1State extends State<Relaxation1> {
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.currentIndex;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F8FF),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: BackButton(color: Colors.blue),
        title: const Text(
          "Relaxation Tools",
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: CustomScrollView(
          slivers: [
            // 🔹 TOOLS GRID
            SliverGrid(
              delegate: SliverChildListDelegate(const [
                ToolCard(
                  title: "Breathing Guides",
                  subtitle:
                      "Short guided breathing exercises to calm your mind.",
                  icon: Icons.air,
                ),
                ToolCard(
                  title: "Mindfulness Tips",
                  subtitle:
                      "Quick practices to bring you to the present moment.",
                  icon: Icons.self_improvement,
                ),
                ToolCard(
                  title: "Short Meditations",
                  subtitle:
                      "2–10 minutes guided meditations for focus and rest.",
                  icon: Icons.spa,
                ),
                ToolCard(
                  title: "Motivational Quotes",
                  subtitle: "Short uplifting messages to boost your mood.",
                  icon: Icons.format_quote,
                ),
              ]),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.15,
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 25)),

            // 🔹 FEATURED TITLE
            const SliverToBoxAdapter(
              child: Text(
                "Featured",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 12)),

            // 🔹 FEATURED ITEMS
            const SliverToBoxAdapter(
              child: FeaturedCard(
                title: "Box Breathing",
                subtitle: "Simple calming breath",
                duration: "2 min",
              ),
            ),
            const SliverToBoxAdapter(
              child: FeaturedCard(
                title: "Focus: 5 min",
                subtitle: "Guided focus meditation",
                duration: "5 min",
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 20)),
          ],
        ),
      ),

      // 🔹 BOTTOM NAVIGATION
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        backgroundColor: Colors.white,
        unselectedItemColor: Colors.black54,
        selectedItemColor: Colors.blue,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          if (index == _currentIndex) return;

          switch (index) {
            case 0:
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) => Home(userName: widget.userName),
                ),
              );
              break;
            case 1:
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) => Analytics(userName: widget.userName),
                ),
              );
              break;
            case 2:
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

/* ===================== TOOL CARD ===================== */

class ToolCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;

  const ToolCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.blue, size: 28),
          const SizedBox(height: 8),

          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),

          const SizedBox(height: 6),

          // 🔑 PREVENTS OVERFLOW
          Expanded(
            child: Text(
              subtitle,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 12, color: Colors.black54),
            ),
          ),
        ],
      ),
    );
  }
}

/* ===================== FEATURED CARD ===================== */

class FeaturedCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String duration;

  const FeaturedCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.duration,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 4),
              Text(subtitle, style: const TextStyle(color: Colors.black54)),
            ],
          ),
          Text(
            duration,
            style: const TextStyle(
              color: Colors.blue,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
