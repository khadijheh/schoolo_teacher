// features/grade/domain/repositories/grade_repository.dart
import 'package:schoolo_teacher/features/grade/domain/entity/grade_entity.dart';

abstract class GradeRepository {
 

  Future<List<GradeEntity>> getGradesBySectionAndSubject({
    required int examId,
    required int sectionId,
    required int subjectId,
  });

  Future<GradeEntity> addGrade({
    required int studentId,
    required int examId,
    required double score,
  });

  Future<void> addSectionGrades({
    required int examId,
    required int sectionId,
    required List<Map<String, dynamic>> grades,
  });

  Future<GradeEntity> updateGrade({
    required int gradeId,
    required double score,
     required int studentId,
    required int examId,
  });

  Future<void> deleteGrade(int gradeId);
}