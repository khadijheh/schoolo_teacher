
import 'package:flutter/material.dart';
import 'package:schoolo_teacher/features/grade/data/datasourc/grade_remote_data_source.dart';
import 'package:schoolo_teacher/features/grade/domain/entity/grade_entity.dart';
import 'package:schoolo_teacher/features/grade/domain/repo/grade_repository.dart';

class GradeRepositoryImpl implements GradeRepository {
  final GradeRemoteDataSource remoteDataSource;

  GradeRepositoryImpl({required this.remoteDataSource});
 
  @override
  Future<List<GradeEntity>> getGradesBySectionAndSubject({
    required int examId,
    required int sectionId,
    required int subjectId,
  }) async {
    debugPrint('[Repository] Getting grades for section:$sectionId, subject:$subjectId');
    try {
      final grades = await remoteDataSource.getGradesBySectionAndSubject(
        examId:examId,
        sectionId: sectionId,
        subjectId: subjectId,
      );
      debugPrint('[Repository] Successfully retrieved ${grades.length} grades');
      return grades
          .map(
            (grade) => GradeEntity(
              id: grade.id,
              studentId: grade.studentId,
              studentName: grade.studentName,
              examId: grade.examId,
              examSubjectName: grade.examSubjectName,
              examType: grade.examType,
              examTotalMarks: grade.examTotalMarks,
              score: grade.score,
              gradedAt: grade.gradedAt,
            ),
          )
          .toList();
    } catch (e) {
      debugPrint('[Repository] Error getting grades: $e');
      rethrow;
    }
  }

  @override
  Future<GradeEntity> addGrade({
    required int studentId,
    required int examId,
    required double score,
  }) async {
    debugPrint('[Repository] Adding grade for student:$studentId, exam:$examId, score:$score');
    try {
      final grade = await remoteDataSource.addGrade(
        studentId: studentId,
        examId: examId,
        score: score,
      );
      debugPrint('[Repository] Grade added successfully with ID: ${grade.id}');
      return grade.toEntity();
    } catch (e) {
      debugPrint('[Repository] Error adding grade: $e');
      rethrow;
    }
  }

  @override
  Future<void> addSectionGrades({
    required int examId,
    required int sectionId,
    required List<Map<String, dynamic>> grades,
  }) async {
    debugPrint('[Repository] Adding section grades for exam:$examId, section:$sectionId, ${grades.length} grades');
    try {
      await remoteDataSource.addSectionGrades(
        examId: examId,
        sectionId: sectionId,
        grades: grades,
      );
      debugPrint('[Repository] Section grades added successfully');
    } catch (e) {
      debugPrint('[Repository] Error adding section grades: $e');
      rethrow;
    }
  }

  @override
  Future<GradeEntity> updateGrade({
    required int gradeId,
    required double score,
     required int studentId,
    required int examId,
  }) async {
 debugPrint('[Repository] Updating grade:$gradeId with student:$studentId, exam:$examId, score:$score');    try {
      final gradeModel = await remoteDataSource.updateGrade(
        examId: examId,
        gradeId: gradeId,
        studentId: studentId,
        score: score,
      );
      debugPrint('[Repository] Grade updated successfully');
      return gradeModel.toEntity();
    } catch (e) {
      debugPrint('[Repository] Error updating grade: $e');
      rethrow;
    }
  }

  @override
  Future<void> deleteGrade(int gradeId) async {
    debugPrint('[Repository] Deleting grade:$gradeId');
    try {
      await remoteDataSource.deleteGrade(gradeId);
      debugPrint('[Repository] Grade deleted successfully');
    } catch (e) {
      debugPrint('[Repository] Error deleting grade: $e');
      rethrow;
    }
  }
}