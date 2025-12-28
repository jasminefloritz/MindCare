import 'package:flutter/material.dart';
import 'package:mind_care/screens/note_model.dart';
import 'note_model.dart';
import 'services/gemini_service.dart';

class ViewEditNoteScreen extends StatefulWidget {
  final Note note;
  final int index;

  const ViewEditNoteScreen({
    super.key,
    required this.note,
    required this.index,
  });

  @override
  State<ViewEditNoteScreen> createState() => _ViewEditNoteScreenState();
}

class _ViewEditNoteScreenState extends State<ViewEditNoteScreen> {
  late TextEditingController _titleController;
  late TextEditingController _contentController;
  bool isEditing = false;
  bool _isAnalyzing = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.note.title);
    _contentController = TextEditingController(text: widget.note.content);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F8FF),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        actions: [
          IconButton(
            icon: _isAnalyzing
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.auto_awesome),
            onPressed: _isAnalyzing
                ? null
                : () async {
                    setState(() => _isAnalyzing = true);

                    final result = await GeminiService.analyzeEmotion(
                      _contentController.text,
                    );

                    setState(() => _isAnalyzing = false);

                    showModalBottomSheet(
                      context: context,
                      backgroundColor: const Color(0xFFF3F8FF),
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(20),
                        ),
                      ),
                      builder: (_) => _buildAnalysisSheet(result),
                    );
                  },
          ),

          IconButton(
            icon: Icon(isEditing ? Icons.check : Icons.edit),
            onPressed: () {
              if (isEditing) {
                Navigator.pop(context, {
                  "action": "edit",
                  "note": Note(
                    title: _titleController.text,
                    content: _contentController.text,
                    date: widget.note.date,
                  ),
                  "index": widget.index,
                });
              }
              setState(() => isEditing = !isEditing);
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              enabled: isEditing,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              decoration: const InputDecoration(border: InputBorder.none),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: TextField(
                controller: _contentController,
                enabled: isEditing,
                maxLines: null,
                expands: true,
                decoration: const InputDecoration(border: InputBorder.none),
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _buildAnalysisSheet(String text) {
  return Padding(
    padding: const EdgeInsets.all(20),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Center(
          child: Icon(Icons.psychology, size: 40, color: Colors.blue),
        ),
        const SizedBox(height: 12),
        const Text(
          "Emotion Insight",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Text(text, style: const TextStyle(fontSize: 16, color: Colors.black87)),
        const SizedBox(height: 20),
        const Text(
          "Note: This is a supportive suggestion, not professional advice.",
          style: TextStyle(fontSize: 12, color: Colors.black45),
        ),
      ],
    ),
  );
}
