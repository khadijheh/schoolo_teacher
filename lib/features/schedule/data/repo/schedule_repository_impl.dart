// features/schedule/data/repositories/schedule_repository_impl.dart
import 'package:flutter/material.dart';
import 'package:schoolo_teacher/core/error/exception.dart';
import 'package:schoolo_teacher/core/error/failure.dart';
import 'package:dartz/dartz.dart';
import 'package:schoolo_teacher/features/schedule/data/datasource/schedule_remote_data_source.dart';
import 'package:schoolo_teacher/features/schedule/data/model/schedule_model.dart';
import 'package:schoolo_teacher/features/schedule/domain/repo/schedule_repository.dart';

class ScheduleRepositoryImpl implements ScheduleRepository {
  final ScheduleRemoteDataSource remoteDataSource;

  ScheduleRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<ScheduleModel>>> getTeacherSchedule() async {
    try {
      debugPrint('Repository: Getting teacher schedule');
      final schedule = await remoteDataSource.getTeacherSchedule();
      debugPrint('Repository: Retrieved ${schedule.length} schedule items');
      return Right(schedule);
    } on ServerException catch (e) {
      debugPrint('Repository Error: ${e.message}');
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, ScheduleModel>> getScheduleDetails(int scheduleId) async {
    try {
      debugPrint('Repository: Getting schedule details for ID: $scheduleId');
      final details = await remoteDataSource.getScheduleDetails(scheduleId);
      return Right(details);
    } on ServerException catch (e) {
      debugPrint('Repository Error: ${e.message}');
      return Left(ServerFailure( e.message));
    }
  }
}