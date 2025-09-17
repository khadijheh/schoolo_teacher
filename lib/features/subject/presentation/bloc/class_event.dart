// part of 'class_bloc.dart';

// abstract class ClassEvent extends Equatable {
//   const ClassEvent();

//   @override
//   List<Object> get props => [];
// }

// class LoadClassesEvent extends ClassEvent {
//   final int subjectId;

//   const LoadClassesEvent({required this.subjectId});

//   @override
//   List<Object> get props => [subjectId];
// }
part of 'class_bloc.dart';

abstract class ClassEvent extends Equatable {
  const ClassEvent();

  @override
  List<Object> get props => [];
}

class LoadClassesEvent extends ClassEvent {
  final int subjectId;

  const LoadClassesEvent({required this.subjectId});

  @override
  List<Object> get props => [subjectId];
}