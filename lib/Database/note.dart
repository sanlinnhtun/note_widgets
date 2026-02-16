import 'package:floor/floor.dart';

@entity
class Note {
  @PrimaryKey(autoGenerate: true)
  final int? id;

  final String title;

  final String body;

  Note(this.id, this.title, this.body);

  Note.withoutID(this.title, this.body) : id = null;
}
