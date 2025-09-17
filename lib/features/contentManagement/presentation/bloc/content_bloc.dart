// content_bloc.dart
import 'dart:io';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:schoolo_teacher/features/contentManagement/domain/entities/content_entity.dart';
import 'package:schoolo_teacher/features/contentManagement/domain/usecases/content_usecases.dart';

part 'content_event.dart';
part 'content_state.dart';

class ContentBloc extends Bloc<ContentEvent, ContentState> {
  final GetSectionContents getSectionContents;
  final CreateContent createContent;
  final UpdateContent updateContent;
  final DeleteContent deleteContent;

  ContentBloc({
    required this.getSectionContents,
    required this.createContent,
    required this.updateContent,
    required this.deleteContent,
  }) : super(ContentInitial()) {
    on<LoadSectionContentsEvent>(_onLoadSectionContents);
    on<AddContentEvent>(_onAddContent);
    on<UpdateContentEvent>(_onUpdateContent);
    on<DeleteContentEvent>(_onDeleteContent);
  }

  Future<void> _onLoadSectionContents(
    LoadSectionContentsEvent event,
    Emitter<ContentState> emit,
  ) async {
    emit(ContentLoading());
    final result = await getSectionContents(
      event.sectionId,
      event.classId,
      event.subjectId,
    );
    result.fold(
      (failure) => emit(ContentError(message: failure.message)),
      (contents) => emit(ContentLoaded(contents: contents)),
    );
  }

  Future<void> _onAddContent(
    AddContentEvent event,
    Emitter<ContentState> emit,
  ) async {
    debugPrint(
      '>>> [BLOC] Loading contents for Section: ${event.sectionId}, Class: ${event.classId}, Subject: ${event.subjectId}',
    );
    debugPrint('Adding new content with title: ${event.title}');
    emit(ContentOperationInProgress());
    final result = await createContent(
      subjectId: event.subjectId,
      teacherId: event.teacherId,
      sectionId: event.sectionId,
      classId: event.classId,
      title: event.title,
      description: event.description,
      files: event.files,
    );
    result.fold(
      (failure) {
        debugPrint('Failed to add content: ${failure.message}');

        emit(ContentError(message: failure.message));
      },
      (content) {
        debugPrint('Content added successfully: ${content.id}');

        emit(ContentOperationSuccess(content: content));
        add(
          LoadSectionContentsEvent(
            sectionId: event.sectionId,
            classId: event.classId,
            subjectId: event.subjectId,
          ),
        );
      },
    );
  }

  Future<void> _onUpdateContent(
    UpdateContentEvent event,
    Emitter<ContentState> emit,
  ) async {
    emit(ContentOperationInProgress());
    final result = await updateContent(
      contentId: event.contentId,
      title: event.title,
      sectionId: event.sectionId,
      subjectId: event.subjectId,
    );
    result.fold((failure) => emit(ContentError(message: failure.message)), (
      content,
    ) {
      emit(ContentOperationSuccess(content: content));
      add(
        LoadSectionContentsEvent(
          sectionId: event.sectionId,
          classId: event.classId,
          subjectId: event.subjectId,
        ),
      );
    });
  }

  Future<void> _onDeleteContent(
    DeleteContentEvent event,
    Emitter<ContentState> emit,
  ) async {
    emit(ContentOperationInProgress());
    final result = await deleteContent(event.contentId);
    result.fold((failure) => emit(ContentError(message: failure.message)), (_) {
      emit(ContentDeletedSuccess(contentId: event.contentId));
      add(
        LoadSectionContentsEvent(
          sectionId: event.sectionId,
          classId: event.classId,
          subjectId: event.subjectId,
        ),
      );
    });
  }
}
