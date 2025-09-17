import 'package:flutter/material.dart';
import 'package:schoolo_teacher/core/error/exception.dart';
import 'package:schoolo_teacher/core/error/failure.dart';
import 'package:dartz/dartz.dart';
import 'package:schoolo_teacher/features/subject/data/datasource/subject_remote_data_source.dart';
import 'package:schoolo_teacher/features/subject/data/models/subject_model.dart';
import 'package:schoolo_teacher/features/subject/domain/repo/subject_repository.dart';

class SubjectRepositoryImpl implements SubjectRepository {
  final SubjectRemoteDataSource remoteDataSource;

  SubjectRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<SubjectModel>>> getTeacherSubjects() async {
    try {
      debugPrint('[SubjectRepository] Fetching teacher subjects from remote data source...');
      final subjects = await remoteDataSource.getTeacherSubjects();
      debugPrint('[SubjectRepository] Successfully received ${subjects.length} subjects');
      return Right(subjects);
    } on ServerException catch (e) {
      debugPrint('[SubjectRepository] ServerException: ${e.message}');
      return Left(ServerFailure(e.message));
    } catch (e) {
      debugPrint('[SubjectRepository] Unexpected error: $e');
      return Left(ServerFailure('Unexpected error'));
    }
  }
}