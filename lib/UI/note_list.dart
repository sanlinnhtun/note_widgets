import 'package:basic_wiget/UI/note_card.dart';
import 'package:basic_wiget/UI/note_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Database/note.dart';
import '../Database/note_dao.dart';

class NoteListPage extends StatelessWidget {
  NoteListPage({super.key});
  final noteDao = Get.find<NoteDao>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Notes")),

      // ✅ Floating Add Button
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final id = await noteDao.insertNote(
            Note.withoutID("New Note", "This is a note body"),
          );
          Get.to(() => NotePage(), arguments: {'noteId': id});
          // print(id);
        },
        child: const Icon(Icons.add),
      ),

      body: StreamBuilder<List<Note>>(
        stream: noteDao.findAllNotes(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No notes yet"));
          }

          final notes = snapshot.data!;

          return ListView.builder(
            itemCount: notes.length,
            itemBuilder: (context, index) {
              final note = notes[index];

              return GestureDetector(
                onTap: () {
                  // Navigate to NotePage with the selected note's ID
                  Get.to(() => NotePage(), arguments: {'noteId': note.id});
                },
                child: NoteCard(note: note),
              );
            },
          );
        },
      ),
    );
  }
}
