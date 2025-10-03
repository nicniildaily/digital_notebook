// import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:pelinotes/database/classes_database_helper.dart';
import 'package:pelinotes/models/class_category_model.dart';

class AddClass extends StatefulWidget {
  final Map<String, dynamic>? myClass;
  AddClass({super.key, this.myClass});

  @override
  State<AddClass> createState() => AddClassState();
}

class AddClassState extends State<AddClass> {
  // Create the text controller. Later use it to retrieve the
  // current value of the TextField.
  final TextEditingController _controller = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final ClassesDatabaseHelper classDbHelper = ClassesDatabaseHelper();

  @override
  void initState() {
    super.initState();
    if (widget.myClass != null) {
      _controller.text = widget.myClass!['className'];
    }
  }

  @override
  void dispose() {
    _controller.dispose();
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
            (widget.myClass == null) ? 'Add Class' : ('Edit ${widget.myClass!['className']}'),

            style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          backgroundColor: Colors.teal,
        ),

        body: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              height: 150.0,
              decoration: BoxDecoration(color: Colors.grey.shade200),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: TextFormField(
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'please enter some text';
                            } else {
                              return null;
                            }
                          },
                          controller: _controller,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.0)),
                            focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.black)),
                            labelText: 'Class Name',
                            labelStyle: TextStyle(color: Colors.black),
                            hintText: 'Enter class name',
                          ),
                        ),
                      ),
                      SizedBox(width: 16.0),
                      ElevatedButton.icon(
                        icon: Icon(Icons.save, color: Colors.white),

                        onPressed: () async {
                          // Validate returns true if the form is valid, or false otherwise.
                          if (_formKey.currentState!.validate()) {
                            if (widget.myClass == null) {
                              ClassCategoryModel classCategories = ClassCategoryModel(className: _controller.text);
                              int id = await classDbHelper.addClassCategory(classCategories);

                              if (mounted) {
                                Navigator.pop(context, id);
                              }
                            } else {
                              ClassCategoryModel classCategory = ClassCategoryModel(
                                className: _controller.text,
                                classId: widget.myClass!['classId'],
                              );
                              int id = await classDbHelper.updateClassCategory(classCategory);
                              if (mounted) Navigator.pop(context, id);
                            }

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  (widget.myClass == null) ? 'New Class added to the List' : 'Class Updated',
                                  style: TextStyle(color: Colors.white, fontSize: 20),
                                ),
                              ),
                            );
                          }
                        },

                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal,
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
                        ),

                        label: Text(
                          (widget.myClass == null) ? 'Save' : 'Update',
                          style: TextStyle(fontSize: 16.0, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
