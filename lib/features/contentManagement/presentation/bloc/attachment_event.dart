import 'dart:io';
import 'package:equatable/equatable.dart';

abstract class AttachmentEvent extends Equatable {
  const AttachmentEvent();

  @override
  List<Object> get props => [];
}

class LoadAttachmentsEvent extends AttachmentEvent {
  final int contentId;

  const LoadAttachmentsEvent({required this.contentId});

  @override
  List<Object> get props => [contentId];
}

class AddAttachmentEvent extends AttachmentEvent {
  final int contentId;
  final File file;
final String description;
  const AddAttachmentEvent({required this.contentId, required this.file,required this.description});

  @override
  List<Object> get props => [contentId, file,description];
}

class DeleteAttachmentEvent extends AttachmentEvent {
  final int attachmentId;
  final int contentId;

  const DeleteAttachmentEvent({
    required this.attachmentId,
    required this.contentId,
  });

  @override
  List<Object> get props => [attachmentId, contentId];
}