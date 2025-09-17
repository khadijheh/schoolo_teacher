// features/grade/domain/usecases/get_grades_usecase.dart
import 'package:schoolo_teacher/features/grade/domain/entity/grade_entity.dart';
import 'package:schoolo_teacher/features/grade/domain/repo/grade_repository.dart';

class GetGradesUseCase {
  final GradeRepository repository;

  GetGradesUseCase(this.repository);

  Future<List<GradeEntity>> call({
    required int sectionId,
    required int subjectId,
    required int examId,
  }) async {
    return repository.getGradesBySectionAndSubject(
      examId: examId,

      sectionId: sectionId,
      subjectId: subjectId,
    );
  }
}

class AddGradeUseCase {
  final GradeRepository repository;

  AddGradeUseCase(this.repository);

  Future<GradeEntity> call({
    required int studentId,
    required int examId,
    required double score,
  }) async {
    return repository.addGrade(
      studentId: studentId,
      examId: examId,
      score: score,
    );
  }
}

class AddSectionGradesUseCase {
  final GradeRepository repository;

  AddSectionGradesUseCase(this.repository);

  Future<void> call({
    required int examId,
    required int sectionId,
    required List<Map<String, dynamic>> grades,
  }) async {
    return repository.addSectionGrades(
      examId: examId,
      sectionId: sectionId,
      grades: grades,
    );
  }
}

class UpdateGradeUseCase {
  final GradeRepository repository;

  UpdateGradeUseCase(this.repository);

  Future<GradeEntity> call({
    required int gradeId,
    required double score,
     required int studentId,
    required int examId,
  }) async {
    return repository.updateGrade(gradeId: gradeId, score: score,examId: examId,studentId: studentId);
  }
}

class DeleteGradeUseCase {
  final GradeRepository repository;

  DeleteGradeUseCase(this.repository);

  Future<void> call(int gradeId) async {
    return repository.deleteGrade(gradeId);
  }
}
