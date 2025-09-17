// features/schedule/domain/usecases/get_schedule_details.dart
import 'package:dartz/dartz.dart';
import 'package:schoolo_teacher/core/error/failure.dart';
import 'package:schoolo_teacher/features/schedule/data/model/schedule_model.dart';
import 'package:schoolo_teacher/features/schedule/domain/repo/schedule_repository.dart';

class GetScheduleDetails {
  final ScheduleRepository repository;

  GetScheduleDetails({required this.repository});

  Future<Either<Failure, ScheduleModel>> call(int scheduleId) async {
    return await repository.getScheduleDetails(scheduleId);
  }
}
