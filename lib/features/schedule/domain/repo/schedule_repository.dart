// features/schedule/domain/repositories/schedule_repository.dart
import 'package:dartz/dartz.dart';
import 'package:schoolo_teacher/core/error/failure.dart';
import 'package:schoolo_teacher/features/schedule/data/model/schedule_model.dart';

abstract class ScheduleRepository {
  Future<Either<Failure, List<ScheduleModel>>> getTeacherSchedule();
  Future<Either<Failure, ScheduleModel>> getScheduleDetails(int scheduleId);
}