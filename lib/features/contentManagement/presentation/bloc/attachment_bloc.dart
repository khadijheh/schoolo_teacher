import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:schoolo_teacher/core/error/failure.dart';
import 'package:schoolo_teacher/features/contentManagement/domain/usecases/attachment_usecases.dart';
import 'package:schoolo_teacher/features/contentManagement/presentation/bloc/attachment_event.dart';
import 'package:schoolo_teacher/features/contentManagement/presentation/bloc/attachment_state.dart';

class AttachmentBloc extends Bloc<AttachmentEvent, AttachmentState> {
  final GetContentAttachments getAttachments;
  final AddAttachment addAttachment;
  final DeleteAttachment deleteAttachment;

  AttachmentBloc({
    required this.getAttachments,
    required this.addAttachment,
    required this.deleteAttachment,
  }) : super(AttachmentInitial()) {
    on<LoadAttachmentsEvent>(_onLoadAttachments);
    on<AddAttachmentEvent>(_onAddAttachment);
    on<DeleteAttachmentEvent>(_onDeleteAttachment);
  }

  Future<void> _onLoadAttachments(
    LoadAttachmentsEvent event,
    Emitter<AttachmentState> emit,
  ) async {
    emit(AttachmentLoading());
    final result = await getAttachments(event.contentId);
    emit(
      result.fold(
        (failure) => AttachmentError(message: _mapFailureToMessage(failure)),

        (attachments) => AttachmentLoaded(attachments: attachments),
      ),
    );
  }
Future<void> _onAddAttachment(
  AddAttachmentEvent event,
  Emitter<AttachmentState> emit,
) async {

  debugPrint('Adding attachment to content: ${event.contentId}');

  emit(AttachmentOperationInProgress());
  
  try {
    final formData = FormData.fromMap({
      'content': event.contentId,
      'files': await MultipartFile.fromFile(
        event.file.path,
        filename: event.file.path.split('/').last,
      ),
      'description': event.description,
    });
    debugPrint('FormData prepared: ${formData.fields}');
    final result = await addAttachment(
      AddAttachmentParams(
        contentId: event.contentId,
        file: event.file,
        description: event.description,
        formData: formData,
      ),
    );
    
    result.fold(
      (failure) {
        debugPrint('Attachment upload failed: ${failure.message}');
        emit(AttachmentError(message: _mapFailureToMessage(failure)));
      },
      (attachment) {
        debugPrint('Attachment uploaded successfully: ${attachment.id} and ${attachment.fileUrl}');
        emit(AttachmentOperationSuccess(attachment: attachment));
        add(LoadAttachmentsEvent(contentId: event.contentId));
      },
    );
  } catch (e) {
    debugPrint('Error in attachment upload: $e');
    emit(AttachmentError(message: 'Failed to upload attachment: $e'));
  }
}
  Future<void> _onDeleteAttachment(
    DeleteAttachmentEvent event,
    Emitter<AttachmentState> emit,
  ) async {
    emit(AttachmentOperationInProgress());
    final result = await deleteAttachment(event.attachmentId);
    result.fold(
      (failure) =>
          emit(AttachmentError(message: _mapFailureToMessage(failure))),
      (_) {
        emit(AttachmentDeletedSuccess(attachmentId: event.attachmentId));
        add(LoadAttachmentsEvent(contentId: event.contentId));
      },
    );
  }

  String _mapFailureToMessage(Failure failure) {
    switch (failure.runtimeType) {
      case ServerFailure:
        return 'Server error: ${failure.message}';
      case NetworkFailure:
        return 'Network error: ${failure.message}';
      default:
        return 'Unexpected error';
    }
  }
}
