import 'package:dartz/dartz.dart';
import 'package:schoolo_teacher/core/error/failure.dart';
import 'package:schoolo_teacher/features/subject/data/models/subject_model.dart';

abstract class SubjectRepository {
  Future<Either<Failure, List<SubjectModel>>> getTeacherSubjects();
}