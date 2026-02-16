// database.dart

// required package imports
import 'dart:async';
import 'package:basic_wiget/Database/note.dart';
import 'package:basic_wiget/Database/note_dao.dart';
import 'package:floor/floor.dart';
import 'package:sqflite/sqflite.dart' as sqflite;

part 'database.g.dart'; // the generated code will be there

@Database(version: 1, entities: [Note])
abstract class AppDatabase extends FloorDatabase {
  NoteDao get noteDao;
}
