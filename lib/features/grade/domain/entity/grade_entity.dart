// features/grade/domain/entities/grade_entity.dart
class GradeEntity {
  final int id;
  final int studentId;
  final String studentName;
  final int examId;
  final String examSubjectName;
  final String examType;
  final double examTotalMarks;
  final double score;
  final DateTime gradedAt;

  GradeEntity({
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
}