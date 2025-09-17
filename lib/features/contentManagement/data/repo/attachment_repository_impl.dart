import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:schoolo_teacher/core/error/exception.dart';
import 'package:schoolo_teacher/core/error/failure.dart';
import 'package:schoolo_teacher/features/contentManagement/data/datasource/attachment_remote_data_source.dart';
import 'package:schoolo_teacher/features/contentManagement/domain/entities/attachment_entity.dart';
import 'package:schoolo_teacher/features/contentManagement/domain/repo/attachment_repository.dart';

class AttachmentRepositoryImpl implements AttachmentRepository {
  final AttachmentRemoteDataSource remoteDataSource;


  AttachmentRepositoryImpl({
    required this.remoteDataSource,
  
  });

  @override
  Future<Either<Failure, List<AttachmentEntity>>> getContentAttachments(int contentId) async {
   

    try {
      final attachments = await remoteDataSource.getContentAttachments(contentId);
      return Right(attachments.map((model) => model.toEntity()).toList());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }
@override
Future<Either<Failure, AttachmentEntity>> addAttachment(int contentId, FormData formData) async {
  try {
    debugPrint('Adding attachment with form data fields: ${formData.fields}');
    debugPrint('Files in form data: ${formData.files}');
    
    final attachment = await remoteDataSource.addAttachment(formData);
    return Right(attachment.toEntity());
  } on ServerException catch (e) {
    debugPrint('Server error adding attachment: ${e.message}');
    return Left(ServerFailure(e.message));
  } on DioException catch (e) {
    debugPrint('Dio error adding attachment: ${e.message}');
    debugPrint('Response: ${e.response?.data}');
    return Left(ServerFailure(e.message ?? 'Network error'));
  } catch (e) {
    debugPrint('Unexpected error adding attachment: $e');
    return Left(ServerFailure('Failed to add attachment'));
  }
}
  // @override
  // Future<Either<Failure, AttachmentEntity>> addAttachment(  int contentId,
  //   FormData formData,) async {
  

  //   try {
  //     final attachment = await remoteDataSource.addAttachment(formData);
  //     return Right(attachment.toEntity());
  //   } on ServerException catch (e) {
  //     return Left(ServerFailure(e.message));
  //   }
  // }

  @override
  Future<Either<Failure, void>> deleteAttachment(int attachmentId) async {
    

    try {
      await remoteDataSource.deleteAttachment(attachmentId);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }
}