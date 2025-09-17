import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:schoolo_teacher/core/error/failure.dart';
import 'package:schoolo_teacher/features/contentManagement/domain/entities/attachment_entity.dart';
import 'package:schoolo_teacher/features/contentManagement/domain/repo/attachment_repository.dart';

class GetContentAttachments {
  final AttachmentRepository repository;

  GetContentAttachments(this.repository);

  Future<Either<Failure, List<AttachmentEntity>>> call(int contentId) async {
    return await repository.getContentAttachments(contentId);
  }
}

class AddAttachment {
  final AttachmentRepository repository;

  AddAttachment(this.repository);

  Future<Either<Failure, AttachmentEntity>> call(
    AddAttachmentParams params,
  ) async {
    return await repository.addAttachment( params.contentId, params.formData);
  }
}

class AddAttachmentParams {
  final int contentId;
  final File file;
  final String? description;
  final FormData formData;

  AddAttachmentParams({
    required this.contentId,
    required this.file,
    this.description,
    required this.formData,
  });
}

class DeleteAttachment {
  final AttachmentRepository repository;

  DeleteAttachment(this.repository);

  Future<Either<Failure, void>> call(int attachmentId) async {
    return await repository.deleteAttachment(attachmentId);
  }
}
