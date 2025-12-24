import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mind_care/screens/calendar_state.dart';
import '../calendar_state.dart';

class Calendar extends StatefulWidget {
  const Calendar({super.key});

  @override
  State<Calendar> createState() => _CalendarState();
}

class _CalendarState extends State<Calendar> {
  DateTime get currentDate => selectedDate.value;
  DateTime displayedMonth = DateTime(
    selectedDate.value.year,
    selectedDate.value.month,
  );

  Future<void> _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate.value,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      selectedDate.value = picked;
      setState(() {
        displayedMonth = DateTime(picked.year, picked.month);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    int daysInMonth = DateTime(
      displayedMonth.year,
      displayedMonth.month + 1,
      0,
    ).day;
    int firstWeekday = DateTime(
      displayedMonth.year,
      displayedMonth.month,
      1,
    ).weekday;
    int startOffset = firstWeekday % 7;
    int totalItems = startOffset + daysInMonth;

    double screenWidth = MediaQuery.of(context).size.width;
    double horizontalPadding = (20 * 2) + (12 * 2);
    double availableWidth = screenWidth - horizontalPadding;
    double cellSize = availableWidth / 7;

    double circleSize = cellSize * 0.55;
    double fontSize = circleSize * 0.5;

    return Scaffold(
      backgroundColor: const Color(0xFFF3F8FF),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF3F8FF),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(12),
                    ),
                  ),
                  child: Stack(
                    children: [
                      Center(
                        child: Text(
                          DateFormat("MMMM yyyy").format(displayedMonth),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Positioned(
                        right: 8,
                        top: 0,
                        bottom: 0,
                        child: IconButton(
                          onPressed: _pickDate,
                          icon: const Icon(Icons.edit, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Text("Sun"),
                      Text("Mon"),
                      Text("Tue"),
                      Text("Wed"),
                      Text("Thu"),
                      Text("Fri"),
                      Text("Sat"),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: GridView.builder(
                    padding: EdgeInsets.zero,
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: totalItems,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 7,
                          mainAxisSpacing: 8,
                          crossAxisSpacing: 12,

                          childAspectRatio: 0.7,
                        ),
                    itemBuilder: (context, index) {
                      if (index < startOffset) return const SizedBox();
                      int day = index - startOffset + 1;
                      DateTime thisDay = DateTime(
                        displayedMonth.year,
                        displayedMonth.month,
                        day,
                      );

                      bool isFuture = thisDay.isAfter(
                        DateTime(
                          currentDate.year,
                          currentDate.month,
                          currentDate.day,
                        ),
                      );
                      bool isToday =
                          thisDay.year == currentDate.year &&
                          thisDay.month == currentDate.month &&
                          thisDay.day == currentDate.day;

                      return FittedBox(
                        fit: BoxFit.contain,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            GestureDetector(
                              onTap: (isToday || isFuture) ? null : () {},
                              child: Container(
                                width: circleSize,
                                height: circleSize,
                                decoration: BoxDecoration(
                                  color: isToday
                                      ? Colors.blue
                                      : (isFuture
                                            ? Colors.grey.shade200
                                            : Colors.grey.shade400),
                                  shape: BoxShape.circle,
                                ),
                                child: isToday || isFuture
                                    ? null
                                    : Icon(
                                        Icons.add,
                                        size: fontSize,
                                        color: Colors.white,
                                      ),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              day.toString(),
                              style: TextStyle(
                                fontSize: fontSize,
                                fontWeight: isToday
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                                color: isToday ? Colors.blue : Colors.black,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
