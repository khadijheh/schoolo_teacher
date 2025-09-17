import 'package:equatable/equatable.dart';
import 'package:schoolo_teacher/features/contentManagement/domain/entities/attachment_entity.dart';

abstract class AttachmentState extends Equatable {
  const AttachmentState();

  @override
  List<Object> get props => [];
}

class AttachmentInitial extends AttachmentState {}

class AttachmentLoading extends AttachmentState {}

class AttachmentLoaded extends AttachmentState {
  final List<AttachmentEntity> attachments;

  const AttachmentLoaded({required this.attachments});

  @override
  List<Object> get props => [attachments];
}

class AttachmentOperationInProgress extends AttachmentState {}

class AttachmentOperationSuccess extends AttachmentState {
  final AttachmentEntity attachment;

  const AttachmentOperationSuccess({required this.attachment});

  @override
  List<Object> get props => [attachment];
}

class AttachmentDeletedSuccess extends AttachmentState {
  final int attachmentId;

  const AttachmentDeletedSuccess({required this.attachmentId});

  @override
  List<Object> get props => [attachmentId];
}

class AttachmentError extends AttachmentState {
  final String message;

  const AttachmentError({required this.message});

  @override
  List<Object> get props => [message];
}
