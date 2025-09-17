// content_state.dart
part of 'content_bloc.dart';

abstract class ContentState extends Equatable {
  const ContentState();

  @override
  List<Object> get props => [];
}

class ContentInitial extends ContentState {}

class ContentLoading extends ContentState {}

class ContentLoaded extends ContentState {
  final List<ContentEntity> contents;

  const ContentLoaded({required this.contents});

  @override
  List<Object> get props => [contents];
}

class ContentOperationInProgress extends ContentState {}

class ContentOperationSuccess extends ContentState {
  final ContentEntity content;

  const ContentOperationSuccess({required this.content});

  @override
  List<Object> get props => [content];
}

class ContentUpdatedSuccess extends ContentState {
  final ContentEntity content;

  const ContentUpdatedSuccess({required this.content});

  @override
  List<Object> get props => [content];
}
class ContentDeletedSuccess extends ContentState {
  final int contentId;

  const ContentDeletedSuccess({required this.contentId});

  @override
  List<Object> get props => [contentId];
}

class ContentError extends ContentState {
  final String message;

  const ContentError({required this.message});

  @override
  List<Object> get props => [message];
}