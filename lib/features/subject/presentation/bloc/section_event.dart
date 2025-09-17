part of 'section_bloc.dart';

abstract class SectionEvent extends Equatable {
  const SectionEvent();

  @override
  List<Object> get props => [];
}

class LoadSectionsEvent extends SectionEvent {
  final int classId;

  const LoadSectionsEvent({required this.classId});

  @override
  List<Object> get props => [classId];
}