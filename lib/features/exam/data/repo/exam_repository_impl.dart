import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:schoolo_teacher/core/error/exception.dart';
import 'package:schoolo_teacher/core/error/failure.dart';
import 'package:schoolo_teacher/features/exam/data/datasource/exam_remote_data_source.dart';
import 'package:schoolo_teacher/features/exam/data/model/exam_model.dart';
import 'package:schoolo_teacher/features/exam/domain/repo/exam_repository.dart';

class ExamRepositoryImpl implements ExamRepository {
  final ExamRemoteDataSource remoteDataSource;

  ExamRepositoryImpl({required this.remoteDataSource});
  @override
  Future<Either<Failure, List<ExamModel>>> getExamsBySubjectAndClass({
    required int subjectId,
    required int classId,
    required int? sectionId,
  }) async {
    debugPrint(
      'ExamRepositoryImpl: Getting exams for subject $subjectId, class $classId, section $sectionId',
    );
    try {
      final exams = await remoteDataSource.getExamsBySubjectAndClass(
        subjectId: subjectId,
        classId: classId,
        sectionId: sectionId,
      );
      debugPrint(
        'ExamRepositoryImpl: Successfully retrieved ${exams.length} exams',
      );
      return Right(exams);
    } on ServerException catch (e) {
      debugPrint('ExamRepositoryImpl: ServerException: ${e.message}');
      return Left(ExamFailure(e.message));
    } catch (e) {
      debugPrint('ExamRepositoryImpl: Unexpected error: $e');
      return Left(ExamFailure('An unexpected error occurred'));
    }
  }
  @override
Future<Either<Failure, void>> markExamAsConducted(int examId) async {
  try {
    await remoteDataSource.markExamAsConducted(examId);
    return const Right(null);
  } on ServerException catch (e) {
    return Left(ExamFailure(e.message));
  } catch (e) {
    return Left(ExamFailure('An unexpected error occurred'));
  }
}
}
