import 'package:pelinotes/models/class_notes_model.dart';

import 'database_helper.dart';

class NotesDatabaseHelper {
  // get all notes
  Future<List<ClassNotesModel>> getAllNotes() async {
    final db = await DatabaseHelper().database;
    List<Map<String, dynamic>> classNotesList = await db.query('class_notes');
    return classNotesList.map((e) => ClassNotesModel.fromMap(e)).toList();
  }

  Future<List<ClassNotesModel>> getNotesByClassId(int classId) async {
    final db = await DatabaseHelper().database;
    List<Map<String, dynamic>> classNotesList = await db.query(
      'class_notes',
      where: 'classId = ?',
      whereArgs: [classId],
      orderBy: 'notesId DESC',
    );

    return classNotesList.map((e) => ClassNotesModel.fromMap(e)).toList();
  }

  // add notes
  Future<int> addClassNotes(ClassNotesModel classNotes) async {
    final db = await DatabaseHelper().database;
    int id = await db.insert('class_notes', classNotes.toMap());
    return id;
  }

  Future<int> updateClassNotes(ClassNotesModel classNotes) async {
    final db = await DatabaseHelper().database;
    int updatedId = await db.update(
      'class_notes',
      classNotes.toMap(),
      where: 'notesId = ?',
      whereArgs: [classNotes.notesId],
    );
    return updatedId;
  }

  // delete notes
  Future<int> deleteClassNotes(int classId) async {
    final db = await DatabaseHelper().database;
    int id = await db.delete('class_notes', where: 'notesId = ?', whereArgs: [classId]);
    return id;
  }
}
