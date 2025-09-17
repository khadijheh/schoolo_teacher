// import 'package:flutter/material.dart';
// import 'package:schoolo_teacher/features/subject/data/models/class_model.dart';
// import 'package:schoolo_teacher/features/subject/domain/repo/class_level_repository.dart';

// class GetClassesBySubject {
//   final ClassRepository repository;

//   GetClassesBySubject(this.repository);

//   Future<List<ClassModel>> call(int subjectId) async {
//     debugPrint('UseCase: Getting classes for subject $subjectId');
//     return await repository.getClassesBySubject(subjectId);
//   }
// }
import 'package:flutter/material.dart';
import 'package:schoolo_teacher/features/subject/data/models/class_model.dart';
import 'package:schoolo_teacher/features/subject/domain/repo/class_level_repository.dart';

class GetClassesBySubject {
  final ClassRepository repository;

  GetClassesBySubject(this.repository);

  Future<List<ClassModel>> call(int subjectId) async {
    debugPrint('UseCase: Getting classes for subject $subjectId');
    return await repository.getClassesBySubject(subjectId);
  }
}