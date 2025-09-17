part of 'teacher_profile_bloc.dart';

class TeacherProfileLoading extends TeacherProfileState {}

class TeacherProfileLoaded extends TeacherProfileState {
  final TeacherModel teacher;

  const TeacherProfileLoaded(this.teacher);

  @override
  List<Object> get props => [teacher];
}

abstract class TeacherProfileState extends Equatable {
  const TeacherProfileState();

  @override
  List<Object> get props => [];
}

class TeacherProfileInitial extends TeacherProfileState {}

class TeacherProfileUpdated extends TeacherProfileState {
  final TeacherModel teacher;

  const TeacherProfileUpdated(this.teacher);

  @override
  List<Object> get props => [teacher];
}

class TeacherProfileError extends TeacherProfileState {
  final String message;

  const TeacherProfileError(this.message);

  @override
  List<Object> get props => [message];
}
