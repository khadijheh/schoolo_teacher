
import 'package:equatable/equatable.dart';
import 'package:schoolo_teacher/features/grade/domain/entity/grade_entity.dart';

abstract class GradeState extends Equatable {
  const GradeState();

  @override
  List<Object> get props => [];
}

class GradeInitial extends GradeState {}

class GradeLoading extends GradeState {}


class GradesLoaded extends GradeState {
  final List<GradeEntity> grades;

  const GradesLoaded(this.grades);

  @override
  List<Object> get props => [grades];
}

class GradeOperationSuccess extends GradeState {
  final String message;

  const GradeOperationSuccess(this.message);

  @override
  List<Object> get props => [message];
}

class GradeError extends GradeState {
  final String message;

  const GradeError(this.message);

  @override
  List<Object> get props => [message];
}