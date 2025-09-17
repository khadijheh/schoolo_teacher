// features/schedule/presentation/bloc/schedule_state.dart
part of 'schedule_bloc.dart';

abstract class ScheduleState extends Equatable {
  const ScheduleState();

  @override
  List<Object> get props => [];
}

class ScheduleInitial extends ScheduleState {}

class ScheduleLoading extends ScheduleState {}

class ScheduleLoaded extends ScheduleState {
  final List<ScheduleModel> schedule;

  const ScheduleLoaded({required this.schedule});

  @override
  List<Object> get props => [schedule];
}

class ScheduleDetailsLoaded extends ScheduleState {
  final ScheduleModel schedule;

  const ScheduleDetailsLoaded({required this.schedule});

  @override
  List<Object> get props => [schedule];
}

class ScheduleError extends ScheduleState {
  final String message;

  const ScheduleError({required this.message});

  @override
  List<Object> get props => [message];
}
