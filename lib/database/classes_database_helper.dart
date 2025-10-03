import 'package:pelinotes/models/class_category_model.dart';

import 'database_helper.dart';

class ClassesDatabaseHelper {
  Future<List<ClassCategoryModel>> getAllClassCategories() async {
    final db = await DatabaseHelper().database;
    List<Map<String, dynamic>> classCategoriesList = await db.query('class_categories', orderBy: 'classId Desc');

    return classCategoriesList.map((e) => ClassCategoryModel.fromMap(e)).toList();
  }

  // insert class
  Future<int> addClassCategory(ClassCategoryModel classCategories) async {
    final db = await DatabaseHelper().database;
    int id = await db.insert('class_categories', classCategories.toMap());
    return id;
  }

  // update class
  Future<int> updateClassCategory(ClassCategoryModel classCategory) async {
    final db = await DatabaseHelper().database;
    int updatedId = await db.update(
      'class_categories',
      classCategory.toMap(),
      where: 'classId = ?',
      whereArgs: [classCategory.classId],
    );
    return updatedId;
  }

  // delete class
  Future<int> deleteClassCategory(int classId) async {
    final db = await DatabaseHelper().database;
    int id = await db.delete('class_categories', where: 'classId = ?', whereArgs: [classId]);
    return id;
  }
}
