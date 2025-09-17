import 'package:equatable/equatable.dart';

class AttachmentEntity extends Equatable {
  final int id;
  final String fileUrl;
  final String? fileName;
  final int fileSize;
  final String? description;
  final int contentId;
  final String? attachmentType;
  final DateTime createdAt;

  const AttachmentEntity({
    required this.id,
    required this.fileUrl,
    this.fileName,
    this.fileSize = 0,
    this.description,
    required this.contentId,
    this.attachmentType,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
    id, fileUrl, fileName, fileSize, description,
    contentId, attachmentType, createdAt
  ];
}