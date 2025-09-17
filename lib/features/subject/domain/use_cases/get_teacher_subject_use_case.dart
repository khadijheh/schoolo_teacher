import 'package:dartz/dartz.dart';
import 'package:schoolo_teacher/core/error/failure.dart';
import 'package:schoolo_teacher/features/subject/domain/repo/subject_repository.dart';
import 'package:schoolo_teacher/features/subject/data/models/subject_model.dart';

class GetTeacherSubjects {
  final SubjectRepository repository;

  GetTeacherSubjects(this.repository);

  Future<Either<Failure, List<SubjectModel>>> call() async {
    return await repository.getTeacherSubjects();
  }
}