class ClassNotesModel {
  final int? notesId;
  final int classId;
  final String topic;
  final String? description;

  ClassNotesModel({this.notesId, required this.classId, required this.topic, this.description});

  Map<String, dynamic> toMap() {
    return {'notesId': notesId, 'classId': classId, 'topic': topic, 'description': description};
  }

  factory ClassNotesModel.fromMap(Map<String, dynamic> dbmap) {
    return ClassNotesModel(
      notesId: dbmap['notesId'] as int?,
      classId: dbmap['classId'] as int,
      topic: dbmap['topic'] as String,
      description: dbmap['description'] as String?,
    );
  }
}
