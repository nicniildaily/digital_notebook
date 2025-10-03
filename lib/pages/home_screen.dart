import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:pelinotes/database/classes_database_helper.dart';
import 'package:pelinotes/models/class_category_model.dart';
import 'package:pelinotes/pages/add_class.dart';
import 'package:pelinotes/pages/notes_screen.dart';
import 'package:sqflite/sqflite.dart';
// import 'package:path/path.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // final TextEditingController _controller = TextEditingController();
  // final _formKey = GlobalKey<FormState>();
  // int? selectedIndex;

  List<ClassCategoryModel> classes = [];

  late Database _database;

  final ClassesDatabaseHelper classDbHelper = ClassesDatabaseHelper();

  @override
  void initState() {
    super.initState();
    // database initialization goes here
    _loadClassCategories();
  }

  _loadClassCategories() async {
    final classCategories = await classDbHelper.getAllClassCategories();
    setState(() {
      classes = classCategories;
      log('classes: $classes');
    });
  }

  // editClass(String updatedClass, int index) {
  //   setState(() {
  //     classes[index]['className'] = updatedClass;
  //   });
  // }

  // void updateClass() async {
  //   if (_formKey.currentState?.validate() ?? false) {
  //     int id = await _database.update(
  //       'classes',
  //       {'className': _controller.text.trim()},
  //       where: 'id = ?',
  //       whereArgs: [classes[selectedIndex!]['id']],
  //     );

  //     setState(() {
  //       classes[selectedIndex!] = {'className': _controller.text.trim()};
  //       selectedIndex = null;
  //       _controller.clear();
  //     });
  //   }
  // }

  // void deleteClass(int classId) {
  //   _database.delete('class_categories', where: 'class_id = ?', whereArgs: [classId]).then((_) {
  //     log('Class deleted with ID: $classId');
  //   });

  //   int index = classes.indexWhere((element) => element == classId);
  // }

  void showDeleteAlertDialog(BuildContext context, int index) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          icon: const Icon(Icons.warning, size: 72.0, color: Colors.teal),
          title: const Text('Delete Class'),
          content: const Text('You are about to delete a class. Are you sure you want to proceed?'),
          actions: <Widget>[
            TextButton(
              child: const Text('NO'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: const Text('YES'),
              onPressed: () async {
                await classDbHelper.deleteClassCategory(classes[index].classId!);
                await _loadClassCategories();

                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Class deleted', style: TextStyle(color: Colors.white, fontSize: 20)),
                    backgroundColor: Colors.red,
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }

  // void addClass(String className) async {
  //   int id = await _database.insert('class_categories', {'class_name': className});

  //   log('Class added with class_id: $id');

  //   setState(() {
  //     classes.add({'class_id': id, 'class_name': className});
  //   });
  // }

  // @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/bg/bg2.png"),
          // image: AssetImage("assets/bg/bg2.png"),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text(
            'Peli Notes',
            style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
          ),

          centerTitle: true,
          backgroundColor: Colors.teal,
        ),

        body: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: ListView.builder(
                  itemCount: classes.length,
                  itemBuilder: (context, index) {
                    // return Text('${index + 1}. ${classes[index]['className']}');
                    return Card(
                      color: Colors.teal,
                      child: ListTile(
                        onTap: () async {
                          final result = await Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => NotesScreen(
                                myClass: {'classId': classes[index].classId, 'className': classes[index].className},
                              ),
                            ),
                          );
                          if (result != null) {
                            _loadClassCategories();
                          }
                        },
                        leading: Text('${index + 1}.', style: TextStyle(color: Colors.white, fontSize: 20)),
                        title: Text('${classes[index].className}', style: TextStyle(color: Colors.white, fontSize: 20)),
                        trailing: IconButton(
                          onPressed: () async {
                            showDeleteAlertDialog(context, index);

                            int id = await classDbHelper.deleteClassCategory(classes[index].classId!);
                          },
                          icon: Icon(Icons.delete, color: Colors.white),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

            // ElevatedButton.icon(
            //   icon: Icon(Icons.add, color: Colors.white),
            //   onPressed: () async {
            //     final result = await Navigator.of(context).push(MaterialPageRoute(builder: (context) => AddClass()));
            //     if (result != null) {
            //       _loadClassCategories();
            //       // addClass(result);
            //     }
            //   },
            //   style: ElevatedButton.styleFrom(backgroundColor: Colors.teal, padding: EdgeInsets.all(18)),
            //   label: Text('Add Class', style: TextStyle(color: Colors.white)),
            // ),
            SizedBox(height: 16.0),
          ],
        ),

        floatingActionButton: FloatingActionButton.extended(
          onPressed: () async {
            final result = await Navigator.of(context).push(MaterialPageRoute(builder: (context) => AddClass()));
            if (result != null) {
              _loadClassCategories();
              // addClass(result);
            }
          },
          icon: Icon(Icons.add, color: Colors.white),
          label: Text("Add Class", style: TextStyle(color: Colors.white)),
          backgroundColor: Colors.teal,
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      ),
    );
  }
}
