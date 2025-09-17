import 'package:schoolo_teacher/features/subject/data/models/section_model.dart';

abstract class SectionRepository {
  Future<List<SectionModel>> getSectionsByClass(int classId);
}