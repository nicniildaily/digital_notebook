import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:pelinotes/database/classes_database_helper.dart';
import 'package:pelinotes/database/notes_database_helper.dart';
import 'package:pelinotes/models/class_category_model.dart';
import 'package:pelinotes/models/class_notes_model.dart';
import 'package:pelinotes/pages/add_class.dart';
import 'package:pelinotes/pages/add_notes.dart';
import 'package:sqflite/sqflite.dart';

class NotesScreen extends StatefulWidget {
  final Map<String, dynamic> myClass;
  NotesScreen({super.key, required this.myClass});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  List<ClassNotesModel> notes = [];
  late Database _database;

  final NotesDatabaseHelper notesDbHelper = NotesDatabaseHelper();

  final ClassesDatabaseHelper classDbHelper = ClassesDatabaseHelper();
  @override
  void initState() {
    super.initState();
    // database initialization goes here
    _loadClassNotes();
  }

  _loadClassNotes() async {
    final classNotes = await notesDbHelper.getNotesByClassId(widget.myClass['classId']);
    setState(() {
      notes = classNotes;
    });
  }

  //  void AddNote() async {
  //   final result = await Navigator.of(
  //     context,
  //   ).push(MaterialPageRoute(builder: (context) =>  AddNotes(AddNotes: {})));

  //   if (result != null) {
  //     setState(() {
  //       notes.insert(0, result); // Add to top
  //     });
  //   }
  // }
  void deleteNote(int index) {
    setState(() {
      notes.removeAt(index);
    });
    Navigator.of(context).pop(); // Close the dialog
  }

  void showDeleteAlertDialog(BuildContext context, int index) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          icon: const Icon(Icons.warning, size: 72.0, color: Colors.teal),
          title: const Text('Delete Notes'),
          content: const Text('You are about to delete a note. Are you sure you want to proceed?'),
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
                int id = await notesDbHelper.deleteClassNotes(notes[index].notesId!);
                await _loadClassNotes();
                log('deleted note id:$id');
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Note deleted', style: TextStyle(color: Colors.white, fontSize: 20)),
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

  @override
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
          title: Text(
            '${widget.myClass['className'] ?? ''} Notes',
            style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          backgroundColor: Colors.teal,
        ),

        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  ElevatedButton.icon(
                    icon: Icon(Icons.add, color: Colors.white),
                    onPressed: () async {
                      final result = await Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => AddNotes(
                            myClass: ClassCategoryModel(
                              className: widget.myClass['className'],
                              classId: widget.myClass['classId'],
                            ),
                          ),
                        ),
                      );

                      if (result != null) {
                        _loadClassNotes();
                      }
                    },
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.teal, padding: EdgeInsets.all(18)),
                    label: Text('Add Notes', style: TextStyle(color: Colors.white)),
                  ),

                  Flexible(
                    child: ElevatedButton.icon(
                      icon: Icon(Icons.edit, color: Colors.white),
                      onPressed: () async {
                        final result = await Navigator.of(
                          context,
                        ).push(MaterialPageRoute(builder: (context) => AddClass(myClass: widget.myClass)));

                        if (result != null) {
                          if (mounted) Navigator.pop(context, result);
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        minimumSize: Size(120, 50),
                        backgroundColor: Colors.teal,
                        padding: EdgeInsets.all(18),
                      ),

                      label: Text(
                        'Edit ${widget.myClass['className']} ',
                        maxLines: 1, // keep it in one line
                        overflow: TextOverflow.ellipsis, // limits overflow
                        softWrap: false,
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: ListView.builder(
                    itemCount: notes.length,
                    itemBuilder: (context, index) {
                      // return Text('${index + 1}. ${classes[index]['className']}');
                      return Card(
                        color: Colors.teal,
                        child: ListTile(
                          onTap: () async {
                            final result = await Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) => AddNotes(
                                  myClass: ClassCategoryModel(
                                    className: widget.myClass['className'],
                                    classId: widget.myClass['classId'],
                                  ),
                                  myNotes: notes[index].toMap(),
                                ),
                              ),
                            );
                            if (result != null) {
                              _loadClassNotes();
                            }
                          },
                          title: Text(
                            '${notes[index].topic}',
                            style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                          subtitle: Text(
                            '${notes[index].description}',
                            maxLines: 1, // keep it in one line
                            overflow: TextOverflow.ellipsis, // limits overflow
                            softWrap: false,
                            style: TextStyle(color: Colors.white, fontSize: 20),
                          ),
                          trailing: IconButton(
                            onPressed: () async {
                              showDeleteAlertDialog(context, index);
                            },
                            icon: Icon(Icons.delete, color: Colors.white),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
