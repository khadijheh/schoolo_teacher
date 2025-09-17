part of 'teacher_profile_bloc.dart';

abstract class TeacherProfileEvent extends Equatable {
  const TeacherProfileEvent();

  @override
  List<Object> get props => [];
}

class UpdateProfileEvent extends TeacherProfileEvent {
  final TeacherModel teacher;
  final String accessToken;

  const UpdateProfileEvent(this.teacher, {required this.accessToken});

  @override
  List<Object> get props => [teacher, accessToken];
}

class LoadTeacherProfileEvent extends TeacherProfileEvent {
  final String accessToken;

  const LoadTeacherProfileEvent(this.accessToken);

  @override
  List<Object> get props => [accessToken];
}
