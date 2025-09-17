// import 'package:schoolo_teacher/features/subject/data/models/student_model.dart';

// class ExamModel {
//   final String id;
//   final String title;
//   final String description;
//   final DateTime date;
//   final int maxScore;
//   final String examType;
//   bool isCompleted;
//   List<Map<String, String>> studentScores;

//   ExamModel({
//     required this.id,
//     required this.title,
//     required this.description,
//     required this.date,
//     required this.maxScore,
//     required this.examType,
//     this.isCompleted = false,
//     this.studentScores = const [],
//   });
//   bool get areScoresValid {
//     for (var student in studentScores) {
//       final score = student['score'];
//       if (score == null || score.isEmpty) return false;
//       final scoreValue = int.tryParse(score);
//       if (scoreValue == null || scoreValue < 0 || scoreValue > maxScore) {
//         return false;
//       }
//     }
//     return true;
//   }
// }

// class StudentGrade {
//   final StudentModel student;
//   int grade;
//   String notes;

//   StudentGrade({
//     required this.student,
//     required this.grade,
//     required this.notes,
//   });
// }
class ExamModel {
  final int id;
  final int subjectId;
  final String subjectName;
  final int academicYear;
  final String academicYearName;
  final int academicTerm;
  final String academicTermName;
  final String examType;
  final DateTime examDate;
  final double totalMarks;
  final int? teacherId;
  final String? teacherName;
  final int targetClass;
  final String targetClassName;
  final int? targetSection;
  final String? targetSectionName;
  final bool isConducted;
  final String? streamType;
  final String? streamTypeDisplay;

  ExamModel({
    required this.id,
    required this.subjectId,
    required this.subjectName,
    required this.academicYear,
    required this.academicYearName,
    required this.academicTerm,
    required this.academicTermName,
    required this.examType,
    required this.examDate,
    required this.totalMarks,
    this.teacherId,
    this.teacherName,
    required this.targetClass,
    required this.targetClassName,
    this.targetSection,
    this.targetSectionName,
    required this.isConducted,
    this.streamType,
    this.streamTypeDisplay,
  });

  factory ExamModel.fromJson(Map<String, dynamic> json) {
    return ExamModel(
      id: json['id'],
      subjectId: json['subject'],
      subjectName: json['subject_name'],
      academicYear: json['academic_year'],
      academicYearName: json['academic_year_name'],
      academicTerm: json['academic_term'],
      academicTermName: json['academic_term_name'],
      examType: json['exam_type'],
      examDate: DateTime.parse(json['exam_date']),
      totalMarks: double.parse(json['total_marks'].toString().replaceAll(',', '')),
      teacherId: json['teacher'],
      teacherName: json['teacher_name'],
      targetClass: json['target_class'],
      targetClassName: json['target_class_name'],
      targetSection: json['target_section'],
      targetSectionName: json['target_section_name'],
      isConducted: json['is_conducted'],
      streamType: json['stream_type'],
      streamTypeDisplay: json['stream_type_display'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'subject': subjectId,
      'subject_name': subjectName,
      'academic_year': academicYear,
      'academic_year_name': academicYearName,
      'academic_term': academicTerm,
      'academic_term_name': academicTermName,
      'exam_type': examType,
      'exam_date': examDate.toIso8601String().split('T')[0],
      'total_marks': totalMarks,
      'teacher': teacherId,
      'teacher_name': teacherName,
      'target_class': targetClass,
      'target_class_name': targetClassName,
      'target_section': targetSection,
      'target_section_name': targetSectionName,
      'is_conducted': isConducted,
      'stream_type': streamType,
      'stream_type_display': streamTypeDisplay,
    };
  }
}