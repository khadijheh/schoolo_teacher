
// import 'package:flutter/material.dart';
// import 'package:schoolo_teacher/features/subject/data/datasource/class_remote_data_source.dart';
// import 'package:schoolo_teacher/features/subject/data/models/class_model.dart';
// import 'package:schoolo_teacher/features/subject/domain/repo/class_level_repository.dart';

// class ClassRepositoryImpl implements ClassRepository {
//   final ClassRemoteDataSource remoteDataSource;

//   ClassRepositoryImpl({required this.remoteDataSource});

//   @override
//   Future<List<ClassModel>> getClassesBySubject(int subjectId) async {
//     try {
//       debugPrint('Repository: Getting classes for subject $subjectId');
//       final classes = await remoteDataSource.getClassesBySubject(subjectId);
//       debugPrint('Repository: Retrieved ${classes.length} classes');
//       return classes;
//     } catch (e) {
//       debugPrint('Repository error: $e');
//       rethrow;
//     }
//   }
// }
import 'package:flutter/material.dart';
import 'package:schoolo_teacher/features/subject/data/datasource/class_remote_data_source.dart';
import 'package:schoolo_teacher/features/subject/data/models/class_model.dart';
import 'package:schoolo_teacher/features/subject/domain/repo/class_level_repository.dart';

class ClassRepositoryImpl implements ClassRepository {
  final ClassRemoteDataSource remoteDataSource;

  ClassRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<ClassModel>> getClassesBySubject(int subjectId) async {
    try {
      debugPrint('Repository: Getting classes for subject $subjectId');
      final classes = await remoteDataSource.getClassesBySubject(subjectId);
      debugPrint('Repository: Retrieved ${classes.length} classes');
      return classes;
    } catch (e) {
      debugPrint('Repository error: $e');
      rethrow;
    }
  }
}