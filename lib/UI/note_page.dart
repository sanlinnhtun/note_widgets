import 'package:basic_wiget/Database/note.dart';
import 'package:basic_wiget/Database/note_dao.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NotePage extends StatefulWidget {
  NotePage({super.key});

  @override
  State<NotePage> createState() => _NotePageState();
}

class _NotePageState extends State<NotePage> {
  final NoteDao noteDao = Get.find<NoteDao>();
  final titleController = TextEditingController();
  final bodyController = TextEditingController();
  final int noteId = Get.arguments['noteId'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: const Text("Note"),
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: () async {
              // print("Title ${titleController.text}");
              // print("Body: ${bodyController.text}");

              final note = Note(
                noteId,
                titleController.text,
                bodyController.text,
              );
              await noteDao.updateNote(note);
              Get.back();
              print("Updated>>>>");
            },
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // ✅ Title Box
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 5,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: TextField(
                controller: titleController,
                decoration: const InputDecoration(
                  hintText: "Title",
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.all(12),
                ),
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 16),

            // ✅ Body Text Area
            Expanded(
              child: StreamBuilder(
                stream: noteDao.findNoteById(noteId),
                builder: (context, asyncSnapshot) {
                  if (asyncSnapshot.connectionState ==
                      ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (!asyncSnapshot.hasData) {
                    return const Center(child: Text("No note found"));
                  }
                  final note = asyncSnapshot.data!;
                  titleController.text = note.title;
                  bodyController.text = note.body;
                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 5,
                          offset: Offset(0, 3),
                        ),
                      ],
                    ),
                    child: TextField(
                      controller: bodyController,
                      maxLines: null,
                      expands: true,
                      keyboardType: TextInputType.multiline,
                      decoration: const InputDecoration(
                        hintText: "Write your note here...",
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.all(12),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
