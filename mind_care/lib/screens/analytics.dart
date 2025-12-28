import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:mind_care/screens/home.dart';
import 'package:mind_care/screens/notes.dart';
import 'package:mind_care/screens/profile.dart';
import 'package:mind_care/screens/lib/db/db_helper.dart';
import 'package:mind_care/screens/services/gemini_service.dart';

class Analytics extends StatefulWidget {
  final String userName;
  const Analytics({super.key, required this.userName});

  @override
  State<Analytics> createState() => _AnalyticsState();
}

class _AnalyticsState extends State<Analytics> {
  final int _currentIndex = 1;
  DateTime selectedMonth = DateTime.now();
  List<Map<String, dynamic>> entries = [];

  final Map<String, int> emojiScore = {
    "😄": 5,
    "🙂": 4,
    "😐": 3,
    "😟": 2,
    "😢": 1,
  };

  final Map<int, String> scoreEmoji = {
    5: "😄",
    4: "🙂",
    3: "😐",
    2: "😟",
    1: "😢",
  };

  @override
  void initState() {
    super.initState();
    loadEntries();
  }

  Future<void> loadEntries() async {
    final data = await DBHelper.getEntries();
    setState(() => entries = data);
  }

  /// ------------------ WEEKLY ------------------
  List<BarChartGroupData> buildWeeklyBars() {
    DateTime now = DateTime.now();
    DateTime startWeek = now.subtract(Duration(days: now.weekday - 1));

    Map<int, List<int>> weekScores = {};

    for (var e in entries) {
      final date = DateTime.parse(e['date']);
      if (date.isAfter(startWeek.subtract(const Duration(days: 1)))) {
        final day = date.weekday;
        final score = emojiScore[e['emoji']] ?? 3;
        weekScores.putIfAbsent(day, () => []).add(score);
      }
    }

    return List.generate(7, (i) {
      final scores = weekScores[i + 1] ?? [];
      double avg =
          scores.isEmpty ? 0 : scores.reduce((a, b) => a + b) / scores.length;

      return BarChartGroupData(
        x: i,
        barRods: [
          BarChartRodData(
            toY: avg,
            width: 16,
            color: Colors.blue,
            borderRadius: BorderRadius.circular(6),
          )
        ],
      );
    });
  }

  /// ------------------ MONTHLY ------------------
  List<BarChartGroupData> buildMonthlyBars() {
    Map<int, List<int>> dailyScores = {};

    for (var e in entries) {
      final date = DateTime.parse(e['date']);
      if (date.month == selectedMonth.month &&
          date.year == selectedMonth.year) {
        final day = date.day;
        final score = emojiScore[e['emoji']] ?? 3;
        dailyScores.putIfAbsent(day, () => []).add(score);
      }
    }

    return dailyScores.entries.map((e) {
      final avg =
          e.value.reduce((a, b) => a + b) / e.value.length;
      return BarChartGroupData(
        x: e.key,
        barRods: [
          BarChartRodData(
            toY: avg,
            width: 10,
            color: Colors.blueAccent,
            borderRadius: BorderRadius.circular(6),
          )
        ],
      );
    }).toList();
  }

  /// ------------------ CHART WITH TAP ------------------
  Widget chart(List<BarChartGroupData> bars, bool weekly) {
    return BarChart(
      BarChartData(
        maxY: 5,
        minY: 0,
        barGroups: bars,
        gridData: FlGridData(show: true),
        borderData: FlBorderData(show: false),

        barTouchData: BarTouchData(
          handleBuiltInTouches: true,
          touchCallback: (event, response) {
            if (event is FlTapUpEvent &&
                response != null &&
                response.spot != null) {
              final value =
                  response.spot!.touchedRodData.toY.round().clamp(1, 5);
              final emoji = scoreEmoji[value]!;

              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                shape: const RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.vertical(top: Radius.circular(20)),
                ),
                builder: (_) => EmojiAnalysisSheet(emoji: emoji),
              );
            }
          },
        ),

        titlesData: FlTitlesData(
          leftTitles: AxisTitles(
            sideTitles: SideTitles(showTitles: true, interval: 1),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, _) {
                if (weekly) {
                  const days = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];
                  return Text(days[value.toInt()]);
                }
                return Text(value.toInt().toString());
              },
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F8FF),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            const SizedBox(height: 50),

            const Text(
              "Weekly Mood Analysis",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 250, child: chart(buildWeeklyBars(), true)),

            const SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Monthly Mood Analysis",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                IconButton(
                  icon: const Icon(Icons.calendar_month),
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: selectedMonth,
                      firstDate: DateTime(2020),
                      lastDate: DateTime.now(),
                    );
                    if (picked != null) {
                      setState(() => selectedMonth = picked);
                    }
                  },
                ),
              ],
            ),
            SizedBox(height: 250, child: chart(buildMonthlyBars(), false)),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) {
          if (i == _currentIndex) return;
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => [
                Home(userName: widget.userName),
                const SizedBox(),
                Notes(userName: widget.userName),
                Profile(userName: widget.userName),
              ][i],
            ),
          );
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: "Analytics"),
          BottomNavigationBarItem(icon: Icon(Icons.note), label: "Notes"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}

/// ------------------ BOTTOM SHEET ------------------
class EmojiAnalysisSheet extends StatefulWidget {
  final String emoji;
  const EmojiAnalysisSheet({super.key, required this.emoji});

  @override
  State<EmojiAnalysisSheet> createState() => _EmojiAnalysisSheetState();
}

class _EmojiAnalysisSheetState extends State<EmojiAnalysisSheet> {
  String analysis = "Analyzing...";
  bool loading = true;

  @override
  void initState() {
    super.initState();
    analyze();
  }

  Future<void> analyze() async {
    final entries = await DBHelper.getEntries();

    final filtered = entries
        .where((e) => e['emoji'] == widget.emoji)
        .map((e) => e['content'])
        .join("\n");

    if (filtered.isEmpty) {
      setState(() {
        analysis = "No entries found for this mood.";
        loading = false;
      });
      return;
    }

    final result = await GeminiService.analyzeEmotion(filtered);

    setState(() {
      analysis = result;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(child: Text(widget.emoji, style: const TextStyle(fontSize: 40))),
          const SizedBox(height: 10),
          const Text("Mood Analysis",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          loading
              ? const Center(child: CircularProgressIndicator())
              : Text(analysis, style: const TextStyle(fontSize: 15)),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
