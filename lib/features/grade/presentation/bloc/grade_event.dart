import 'package:equatable/equatable.dart';

abstract class GradeEvent extends Equatable {
  const GradeEvent();

  @override
  List<Object> get props => [];
}

class LoadGrades extends GradeEvent {
  final int sectionId;
  final int subjectId;
    final int examId;


  const LoadGrades({required this.sectionId, required this.subjectId,required this.examId});

  @override
  List<Object> get props => [sectionId, subjectId,examId];
}

class AddGrade extends GradeEvent {
  final int studentId;
  final int examId;
  final double score;

  const AddGrade({
    required this.studentId,
    required this.examId,
    required this.score,
  });

  @override
  List<Object> get props => [studentId, examId, score];
}

class AddSectionGrades extends GradeEvent {
  final int examId;
  final int sectionId;
  final List<Map<String, dynamic>> grades;

  const AddSectionGrades({
    required this.examId,
    required this.sectionId,
    required this.grades,
  });

  @override
  List<Object> get props => [examId, sectionId, grades];
}

class UpdateGrade extends GradeEvent {
  final int gradeId;
  final double score;

  final int studentId;
  final int examId;
  const UpdateGrade({
    required this.gradeId,
    required this.score,
    required this.examId,
    required this.studentId,
  });

  @override
  List<Object> get props => [gradeId, score,examId,studentId];
}

class DeleteGrade extends GradeEvent {
  final int gradeId;

  const DeleteGrade(this.gradeId);

  @override
  List<Object> get props => [gradeId];
}
