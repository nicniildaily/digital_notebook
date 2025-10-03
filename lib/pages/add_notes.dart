import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:pelinotes/models/class_category_model.dart';
import 'package:pelinotes/models/class_notes_model.dart';
import 'package:pelinotes/database/notes_database_helper.dart';
// import 'package:sqflite/sqflite.dart';

class AddNotes extends StatefulWidget {
  final Map<String, dynamic>? myNotes;
  final ClassCategoryModel myClass;

  AddNotes({super.key, required this.myClass, this.myNotes});

  @override
  State<AddNotes> createState() => _AddNotesState();
}

class _AddNotesState extends State<AddNotes> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  initState() {
    super.initState();
    if (widget.myNotes != null) {
      _titleController.text = widget.myNotes!['topic'] ?? '';
      _descriptionController.text = widget.myNotes!['description'] ?? '';
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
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
            // ignore: unnecessary_null_comparison
            widget.myNotes == null ? 'Add Notes' : 'Edit Notes',

            style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          backgroundColor: Colors.teal,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Card(
                color: Colors.teal,
                child: Padding(
                  padding: EdgeInsets.all(5.0),
                  child: Text(widget.myClass.className, style: TextStyle(fontSize: 18, color: Colors.white)),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(color: Colors.grey.shade200, borderRadius: BorderRadius.circular(12.0)),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      TextFormField(
                        controller: _titleController,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter a title';
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.0)),
                          focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.black)),
                          labelText: 'Notes Title',
                          labelStyle: TextStyle(color: Colors.black),
                          hintText: 'Enter Title',
                        ),
                      ),
                      const SizedBox(height: 16.0),
                      TextFormField(
                        controller: _descriptionController,
                        maxLines: 8,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter a description';
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          labelText: 'Description',
                          hintText: 'Enter description',
                          labelStyle: TextStyle(color: Colors.black),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.0)),
                          focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.black)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    ElevatedButton.icon(
                      icon: Icon(Icons.save, color: Colors.white),
                      onPressed: () async {
                        if (_formKey.currentState!.validate()) {
                          final NotesDatabaseHelper notesDbHelper = NotesDatabaseHelper();
                          if (widget.myNotes == null) {
                            // saving note to db

                            ClassNotesModel classNotes = ClassNotesModel(
                              classId: widget.myClass.classId!,
                              topic: _titleController.text,
                              description: _descriptionController.text,
                            );

                            int id = await notesDbHelper.addClassNotes(classNotes);

                            Navigator.pop(context, id);

                            log('added with id $id');
                          } else {
                            ClassNotesModel classNotes = ClassNotesModel(
                              notesId: widget.myNotes!['notesId'],
                              classId: widget.myClass.classId!,
                              topic: _titleController.text,
                              description: _descriptionController.text,
                            );
                            int id = await notesDbHelper.updateClassNotes(classNotes);
                            if (mounted) Navigator.pop(context, id);
                          }

                          // Navigator.pop(context, {
                          //   'title': _titleController.text,
                          //   'description': _descriptionController.text,
                          // });

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                (widget.myNotes == null) ? 'New note added to the List' : 'Note Updated',
                                style: TextStyle(color: Colors.white, fontSize: 20),
                              ),
                              backgroundColor: Colors.teal,
                            ),
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.teal, padding: const EdgeInsets.all(18)),
                      label: Text(
                        (widget.myNotes == null) ? 'Save' : 'Update',
                        style: const TextStyle(fontSize: 16.0, color: Colors.white),
                      ),
                    ),

                    // ElevatedButton.icon(
                    //   icon: Icon(Icons.edit, color: Colors.white),
                    //   onPressed: () {
                    //     Navigator.of(context).push(MaterialPageRoute(builder: (context) => EditNotes()));
                    //   },
                    //   style: ElevatedButton.styleFrom(backgroundColor: Colors.teal, padding: EdgeInsets.all(18)),
                    //   label: Text('Edit Notes', style: TextStyle(color: Colors.white)),
                    // ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
