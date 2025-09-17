
import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:dio/src/form_data.dart';
import 'package:flutter/material.dart';
import 'package:schoolo_teacher/core/error/exception.dart';
import 'package:schoolo_teacher/core/error/failure.dart';
import 'package:schoolo_teacher/features/contentManagement/data/datasource/attachment_remote_data_source.dart';
import 'package:schoolo_teacher/features/contentManagement/data/datasource/content_remote_data_source.dart';
import 'package:schoolo_teacher/features/contentManagement/data/models/content_model.dart';
import 'package:schoolo_teacher/features/contentManagement/domain/entities/content_entity.dart';
import 'package:schoolo_teacher/features/contentManagement/domain/entities/content_model_to_entity.dart';
import 'package:schoolo_teacher/features/contentManagement/domain/repo/content_repository.dart';

class ContentRepositoryImpl implements ContentRepository {
  final ContentRemoteDataSource remoteDataSource;
 final AttachmentRemoteDataSource attachmentRemoteDataSource; 
  ContentRepositoryImpl({required this.remoteDataSource ,required this.attachmentRemoteDataSource, });

  @override
  Future<Either<Failure, List<ContentEntity>>> getSectionContents(
    int sectionId,
    int classId,
    int subjectId,
  ) async {
    try {
      debugPrint('Getting contents for section: $sectionId, class: $classId, subject: $subjectId');
      
      final response = await remoteDataSource.getSectionContents(
        sectionId,
        classId,
        subjectId,
      );
      
      debugPrint('Mapping ${response.length} contents to entities');
      final contents = response
          .map((content) => ContentModel.fromJson(content).toEntity())
          .toList();
          
      debugPrint('Contents retrieval successful');
      return Right(contents);
    } on ServerException catch (e) {
      debugPrint('Server error getting contents: ${e.message}');
      return Left(ServerFailure(e.message));
    } catch (e) {
      debugPrint('Unexpected error getting contents: $e');
      return Left(ServerFailure(e.toString()));
    }
  }
@override
Future<Either<Failure, ContentEntity>> createContent({
  required int subjectId,
  required int sectionId,
  required String title,
  String? description,
  List<File>? files,
}) async {
  try {
    debugPrint('Creating content with title: $title');
    debugPrint('Creating content with ${files?.length ?? 0} files');

    

    // 2. إنشاء المحتوى
    final response = await remoteDataSource.createContent( subjectId: subjectId,
        sectionId: sectionId,
        title: title,
        description: description,
          files: files, );
    final content = ContentModel.fromJson(response).toEntity();

    debugPrint('Content created with ID: ${content.id}');

    if (files != null && files.isNotEmpty && content.attachments.isEmpty) {
      debugPrint('Adding ${files.length} attachments separately');

      for (final file in files) {
        try {
          final attachmentFormData = FormData.fromMap({
            'content': content.id,
            'files': await MultipartFile.fromFile(file.path),
          });

          await attachmentRemoteDataSource.addAttachment(attachmentFormData);
          debugPrint('Added attachment: ${file.path}');
        } catch (e) {
          debugPrint('Failed to add attachment: ${e.toString()}');
         
        }
      }

      final updatedContent = await remoteDataSource.getContent(content.id);
      return Right(ContentModel.fromJson(updatedContent).toEntity());
    }

    return Right(content);
  } on ServerException catch (e) {
    debugPrint('Server error: ${e.message}');
    return Left(ServerFailure(e.message));
  } catch (e) {
    debugPrint('Unexpected error: $e');
    return Left(ServerFailure(e.toString()));
  }
}
  // @override
  // Future<Either<Failure, ContentEntity>> createContent({
  //   required int subjectId,
  //   required int sectionId,
  //   required String title,
  //   String? description,
  //   List<File>? files,
  // }) async {
   
  //   try {
  //     debugPrint('Creating content with title: $title');
  //      debugPrint('Creating content with ${files?.length ?? 0} files');
  //     // First create the content
  //     final response = await remoteDataSource.createContent(
  //       subjectId: subjectId,
  //       sectionId: sectionId,
  //       title: title,
  //       description: description,
  //         files: files, 
  //     );
  //         final updatedContent = await remoteDataSource.getContent(response['id']);

  //     debugPrint('Content created, response: $response');
  //     final content = ContentModel.fromJson(updatedContent).toEntity();
    
  //   if (files != null && files.isNotEmpty && content.attachments.isEmpty) {
  //     for (final file in files) {
  //       try {
  //         await attachmentRemoteDataSource.addAttachment(
         
  //         );
  //       } catch (e) {
  //         debugPrint('Failed to add attachment separately: ${e.toString()}');
  //       }
  //     }
  //      final updated = await remoteDataSource.getContent(content.id);
  //     return Right(ContentModel.fromJson(updated).toEntity());
  //      }
  //     debugPrint('Content creation successful');
  //     return Right(content);
  //   } on ServerException catch (e) {
  //     debugPrint('Server error creating content: ${e.message}');
  //     return Left(ServerFailure(e.message));
  //   } catch (e) {
  //     debugPrint('Unexpected error creating content: $e');
  //     return Left(ServerFailure(e.toString()));
  //   }
  // }

 Future<Either<Failure, ContentEntity>> getContent(int id) async {
    try {
      final content = await remoteDataSource.getContent(id);
      return Right(ContentModel.fromJson(content).toEntity());
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
  @override
  Future<Either<Failure, ContentEntity>> updateContent({
    required int contentId,
    required String title,
    required int sectionId,
    required int subjectId,
 
  }) async {
    try {
      debugPrint('Updating content $contentId');
      
      final response = await remoteDataSource.updateContent(
        contentId: contentId,
        title: title,sectionId: sectionId,
        subjectId: subjectId
        

      );
      
      debugPrint('Content updated, response: $response');
      final content = ContentModel.fromJson(response).toEntity();
      
      // TODO: Handle file updates/deletes
      
      debugPrint('Content update successful');
      return Right(content);
    } on ServerException catch (e) {
      debugPrint('Server error updating content: ${e.message}');
      return Left(ServerFailure(e.message));
    } catch (e) {
      debugPrint('Unexpected error updating content: $e');
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteContent(int contentId) async {
    try {
      debugPrint('Deleting content $contentId');
      
      await remoteDataSource.deleteContent(contentId);
      
      debugPrint('Content deleted successfully');
      return const Right(null);
    } on ServerException catch (e) {
      debugPrint('Server error deleting content: ${e.message}');
      return Left(ServerFailure(e.message));
    } catch (e) {
      debugPrint('Unexpected error deleting content: $e');
      return Left(ServerFailure(e.toString()));
    }
  }
}