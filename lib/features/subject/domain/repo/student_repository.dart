// features/student/domain/repositories/student_repository.dart
import 'package:schoolo_teacher/features/subject/data/models/student_model.dart';

abstract class StudentRepository {
  Future<List<StudentModel>> getStudentsBySection({
    required int classId,
    required int sectionId,
  });
}