// features/grade/data/models/grade_model.dart
import 'package:schoolo_teacher/features/grade/domain/entity/grade_entity.dart';

class GradeModel {
  final int id;
  final int studentId;
  final String studentName;
  final int examId;
  final String examSubjectName;
  final String examType;
  final double examTotalMarks;
  final double score;
  final DateTime gradedAt;

  GradeModel({
    required this.id,
    required this.studentId,
    required this.studentName,
    required this.examId,
    required this.examSubjectName,
    required this.examType,
    required this.examTotalMarks,
    required this.score,
    required this.gradedAt,
  });

  factory GradeModel.fromJson(Map<String, dynamic> json) {
    return GradeModel(
      id: json['id'],
      studentId: json['student'],
      studentName: json['student_name'],
      examId: json['exam'],
      examSubjectName: json['exam_subject_name'],
      examType: json['exam_type'],
      examTotalMarks: double.parse(json['exam_total_marks']),
      score: double.parse(json['score']),
      gradedAt: DateTime.parse(json['graded_at']),
    );
  }
  GradeEntity toEntity() {
    return GradeEntity(
      id: id,
      studentId: studentId,
      studentName: studentName,
      examId: examId,
      examSubjectName: examSubjectName,
      examType: examType,
      examTotalMarks: examTotalMarks,
      score: score,
      gradedAt: gradedAt,
    );
  }
}
