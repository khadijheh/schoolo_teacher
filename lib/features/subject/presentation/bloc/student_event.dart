// features/student/presentation/bloc/student_event.dart

import 'package:equatable/equatable.dart';

abstract class StudentEvent extends Equatable {
  const StudentEvent();

  @override
  List<Object> get props => [];
}

class LoadStudentsEvent extends StudentEvent {
  final int classId;
  final int sectionId;

  const LoadStudentsEvent({
    required this.classId,
    required this.sectionId,
  });

  @override
  List<Object> get props => [classId, sectionId];
}