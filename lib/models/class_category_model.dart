class ClassCategoryModel {
  // The classId is optional (nullable because it's assigned by the DB)
  final int? classId;
  final String className;

  // Constructor
  ClassCategoryModel({this.classId, required this.className});

  // Method to convert a ClassCategory object into a Map for saving to the database
  Map<String, dynamic> toMap() {
    return {'classId': classId, 'className': className};
  }

  // Method to convert a Map into a ClassCategory object
  factory ClassCategoryModel.fromMap(Map<String, dynamic> map) {
    return ClassCategoryModel(classId: map['classId'] as int, className: map['className'] as String);
  }

  // Method to convert a ClassCategory object into a String - for debugging
  @override
  String toString() => 'ClassCategoryModel(classId: $classId, className: $className)';
}
