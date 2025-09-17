// import 'package:schoolo_teacher/features/subject/data/models/class_model.dart';

// abstract class ClassRepository {
//   Future<List<ClassModel>> getClassesBySubject(int subjectId);
// }
import 'package:schoolo_teacher/features/subject/data/models/class_model.dart';

abstract class ClassRepository {
  Future<List<ClassModel>> getClassesBySubject(int subjectId);
}