import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:schoolo_teacher/features/schedule/data/model/schedule_model.dart';
import 'package:schoolo_teacher/features/schedule/domain/usecases/get_schedule_details.dart';
import 'package:schoolo_teacher/features/schedule/domain/usecases/get_teacher_schedule.dart';

part 'schedule_event.dart';
part 'schedule_state.dart';

class ScheduleBloc extends Bloc<ScheduleEvent, ScheduleState> {
  final GetTeacherSchedule getTeacherSchedule;
  final GetScheduleDetails getScheduleDetails;

  ScheduleBloc({
    required this.getTeacherSchedule,
    required this.getScheduleDetails,
  }) : super(ScheduleInitial()) {
    on<FetchTeacherSchedule>(_onFetchTeacherSchedule);
    on<FetchScheduleDetails>(_onFetchScheduleDetails);
  }

  Future<void> _onFetchTeacherSchedule(
    FetchTeacherSchedule event,
    Emitter<ScheduleState> emit,
  ) async {
    emit(ScheduleLoading());
    debugPrint('BLoC: Fetching teacher schedule');

    final result = await getTeacherSchedule();

    result.fold(
      (failure) {
        debugPrint('BLoC Error: ${failure.message}');
        emit(ScheduleError(message: failure.message));
      },
      (schedule) {
        debugPrint(
          'BLoC: Successfully fetched ${schedule.length} schedule items',
        );
        emit(ScheduleLoaded(schedule: schedule));
      },
    );
  }

  Future<void> _onFetchScheduleDetails(
    FetchScheduleDetails event,
    Emitter<ScheduleState> emit,
  ) async {
    emit(ScheduleLoading());
    debugPrint('BLoC: Fetching schedule details for ID: ${event.scheduleId}');

    final result = await getScheduleDetails(event.scheduleId);

    result.fold(
      (failure) {
        debugPrint('BLoC Error: ${failure.message}');
        emit(ScheduleError(message: failure.message));
      },
      (details) {
        debugPrint('BLoC: Successfully fetched schedule details');
        emit(ScheduleDetailsLoaded(schedule: details));
      },
    );
  }
}
