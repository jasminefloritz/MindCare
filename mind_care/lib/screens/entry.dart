import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mind_care/screens/lib/db/db_helper.dart';
import 'package:mind_care/screens/lib/models/entry_model.dart';

class Entry extends StatefulWidget {
  final String? selectedEmoji;
  const Entry({super.key, this.selectedEmoji});

  @override
  State<Entry> createState() => _EntryState();
}

class _EntryState extends State<Entry> {
  final titleController = TextEditingController();
  final contentController = TextEditingController();
  String emoji = "🙂";
  File? image;

  @override
  void initState() {
    super.initState();
    if (widget.selectedEmoji != null) {
      emoji = widget.selectedEmoji!;
    }
  }

  Future<void> pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() => image = File(picked.path));
    }
  }

  Future<void> saveEntry() async {
    if (titleController.text.isEmpty && contentController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please write something first")),
      );
      return;
    }

    final entry = EntryModel(
      emoji: emoji,
      title: titleController.text,
      content: contentController.text,
      imagePath: image?.path,
      date: DateTime.now().toString(),
    );

    await DBHelper.insertEntry(entry.toMap());
    Navigator.pop(context);
  }

  Widget buildCard({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F8FF),
      appBar: AppBar(title: const Text("New Entry"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            buildCard(
              child: Center(
                child: Text(emoji, style: const TextStyle(fontSize: 50)),
              ),
            ),

            buildCard(
              child: TextField(
                controller: titleController,
                decoration: const InputDecoration(
                  hintText: "Title",
                  border: InputBorder.none,
                ),
              ),
            ),

            buildCard(
              child: TextField(
                controller: contentController,
                maxLines: 5,
                decoration: const InputDecoration(
                  hintText: "Write how you feel...",
                  border: InputBorder.none,
                ),
              ),
            ),

            buildCard(
              child: Column(
                children: [
                  if (image != null)
                    Image.file(image!, height: 150, fit: BoxFit.cover),
                  TextButton.icon(
                    onPressed: pickImage,
                    icon: const Icon(Icons.image),
                    label: const Text("Add Photo"),
                  ),
                ],
              ),
            ),

            ElevatedButton(
              onPressed: saveEntry,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                padding: const EdgeInsets.all(16),
              ),
              child: const Text("Save Entry"),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    titleController.dispose();
    contentController.dispose();
    super.dispose();
  }
}
