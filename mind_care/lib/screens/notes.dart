import 'package:flutter/material.dart';
import 'package:mind_care/screens/home.dart';
import 'package:mind_care/screens/analytics.dart';
import 'package:mind_care/screens/profile.dart';
import 'note_model.dart';
import 'add_note.dart';
import 'view_edit_note.dart';

class Notes extends StatefulWidget {
  final String userName; // <-- userName parameter

  const Notes({super.key, required this.userName});

  @override
  State<Notes> createState() => _NotesState();
}

class _NotesState extends State<Notes> {
  final int _currentIndex = 2; // Notes tab
  final List<Note> _notes = [];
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
        child: _notes.isEmpty
            ? const Center(
                child: Text(
                  'Write your first entry.\nTap + to start journaling.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.black45, fontSize: 18),
                ),
              )
            : ListView.builder(
                itemCount: _notes.length,
                itemBuilder: (context, index) {
                  final note = _notes[index];
                  return GestureDetector(
                    onTap: () async {
                      final result = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              ViewEditNoteScreen(note: note, index: index),
                        ),
                      );

                      if (result == null) return;

                      setState(() {
                        if (result["action"] == "delete") {
                          _notes.removeAt(result["index"]);
                        } else if (result["action"] == "edit") {
                          _notes[result["index"]] = result["note"];
                        }
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  note.title,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  note.content,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(color: Colors.black54),
                                ),
                              ],
                            ),
                          ),
                          PopupMenuButton<String>(
                            onSelected: (value) {
                              if (value == "delete") {
                                setState(() => _notes.removeAt(index));
                              } else if (value == "edit") {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => ViewEditNoteScreen(
                                      note: note,
                                      index: index,
                                    ),
                                  ),
                                );
                              }
                            },
                            itemBuilder: (context) => [
                              const PopupMenuItem(
                                value: "edit",
                                child: Text("Edit"),
                              ),
                              const PopupMenuItem(
                                value: "delete",
                                child: Text("Delete"),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
      ),

      floatingActionButton: Column(
        mainAxisSize:
            MainAxisSize.min, // Keeps the column tight around the button/text
        children: [
          FloatingActionButton(
            onPressed: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AddNoteScreen()),
              );

              if (result != null && result is Note) {
                setState(() {
                  _notes.add(result);
                });
              }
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
