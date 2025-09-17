import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:schoolo_teacher/core/error/failure.dart';
import 'package:schoolo_teacher/features/contentManagement/domain/entities/attachment_entity.dart';

abstract class AttachmentRepository {
  Future<Either<Failure, List<AttachmentEntity>>> getContentAttachments(
    int contentId,
  );
  Future<Either<Failure, AttachmentEntity>> addAttachment(
    int contentId,
    FormData formData,
  );
  Future<Either<Failure, void>> deleteAttachment(int attachmentId);
}
