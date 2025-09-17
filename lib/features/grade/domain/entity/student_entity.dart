// features/grade/domain/entities/student_entity.dart
class StudentEntity {
  final int id;
  final String fullName;
  final String fatherName;
  final String className;
  final String sectionName;

  StudentEntity({
    required this.id,
    required this.fullName,
    required this.fatherName,
    required this.className,
    required this.sectionName,
  });
}