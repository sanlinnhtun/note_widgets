import 'package:basic_wiget/Database/database.dart';
import 'package:basic_wiget/Database/note_dao.dart';
import 'package:basic_wiget/UI/note_list.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      home: FutureBuilder<AppDatabase>(
        future: $FloorAppDatabase.databaseBuilder('app_database.db').build(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            if (snapshot.data != null) {
              if (snapshot.hasData) {
                NoteDao noteDao = snapshot.data!.noteDao;
                Get.put<NoteDao>(noteDao);
              }
            }
            return NoteListPage();
          } else if (snapshot.hasError) {
            return Text("Heyyy.., you have error");
          } else {
            return (Text("  Loading..."));
          }
        },
      ),
    );
  }
}
