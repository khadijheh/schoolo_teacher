// features/schedule/presentation/bloc/schedule_event.dart
part of 'schedule_bloc.dart';

abstract class ScheduleEvent extends Equatable {
  const ScheduleEvent();

  @override
  List<Object> get props => [];
}

class FetchTeacherSchedule extends ScheduleEvent {}

class FetchScheduleDetails extends ScheduleEvent {
  final int scheduleId;

  const FetchScheduleDetails({required this.scheduleId});

  @override
  List<Object> get props => [scheduleId];
}