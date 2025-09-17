import 'package:schoolo_teacher/core/error/failure.dart';
import 'package:schoolo_teacher/features/exam/data/model/exam_model.dart';

import 'package:dartz/dartz.dart';
abstract class ExamRepository {
  Future<Either<Failure, List<ExamModel>>> getExamsBySubjectAndClass({
    required int subjectId,
    required int classId,
    required int? sectionId,
  });
  Future<Either<Failure, void>> markExamAsConducted(int examId);
}
