part of 'section_bloc.dart';

abstract class SectionState extends Equatable {
  const SectionState();

  @override
  List<Object> get props => [];
}

class SectionInitial extends SectionState {}

class SectionLoading extends SectionState {}

class SectionLoaded extends SectionState {
  final List<SectionModel> sections;

  const SectionLoaded({required this.sections});

  @override
  List<Object> get props => [sections];
}

class SectionError extends SectionState {
  final String message;

  const SectionError({required this.message});

  @override
  List<Object> get props => [message];
}