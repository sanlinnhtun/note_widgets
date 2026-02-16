import 'package:basic_wiget/Database/note.dart';
import 'package:basic_wiget/Database/note_dao.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NoteCard extends StatelessWidget {
  final Note note;

  const NoteCard({super.key, required this.note});

  @override
  Widget build(BuildContext context) {
    final noteDao = Get.find<NoteDao>();

    return Dismissible(
      key: ValueKey(note.id),
      onDismissed: (_) => noteDao.deleteNote(note),
      background: Container(color: Colors.red),

      child: Card(
        margin: const EdgeInsets.all(8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: ListTile(
          title: Text(
            note.title,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text(
            note.body,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ),
    );
  }
}
