// features/schedule/domain/usecases/get_teacher_schedule.dart
import 'package:dartz/dartz.dart';
import 'package:schoolo_teacher/core/error/failure.dart';
import 'package:schoolo_teacher/features/schedule/data/model/schedule_model.dart';
import 'package:schoolo_teacher/features/schedule/domain/repo/schedule_repository.dart';

class GetTeacherSchedule {
  final ScheduleRepository repository;

  GetTeacherSchedule({required this.repository});

  Future<Either<Failure, List<ScheduleModel>>> call() async {
    return await repository.getTeacherSchedule();
  }
}