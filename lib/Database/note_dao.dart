import 'package:basic_wiget/Database/note.dart';
import 'package:floor/floor.dart';

@dao
abstract class NoteDao {
  @Query('SELECT * FROM Note')
  Stream<List<Note>> findAllNotes();

  @Query('SELECT * FROM Note WHERE id = :id')
  Stream<Note?> findNoteById(int id);

  @insert
  Future<int> insertNote(Note note);

  @update
  Future<void> updateNote(Note note);

  @delete
  Future<void> deleteNote(Note note);
}
