// content_usecases.dart
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:schoolo_teacher/core/error/failure.dart';
import 'package:schoolo_teacher/features/contentManagement/domain/entities/content_entity.dart';
import 'package:schoolo_teacher/features/contentManagement/domain/repo/content_repository.dart';

class GetSectionContents {
  final ContentRepository repository;

  GetSectionContents(this.repository);

  Future<Either<Failure, List<ContentEntity>>> call(
    int sectionId,
    int classId,
    int subjectId,
  ) async {
    return await repository.getSectionContents(sectionId, classId, subjectId);
  }
}

class CreateContent {
  final ContentRepository repository;

  CreateContent(this.repository);

  Future<Either<Failure, ContentEntity>> call({
    required int subjectId,
    required int? teacherId,
    required int sectionId,
    required int classId,
    required String title,
    String? description,
    List<File>? files,
  }) async {
    return await repository.createContent(
      subjectId: subjectId,
      sectionId: sectionId,
      title: title,
      description: description,
      files: files,
    );
  }
}

class UpdateContent {
  final ContentRepository repository;

  UpdateContent(this.repository);

  Future<Either<Failure, ContentEntity>> call({
    required int contentId,
    required String title,

    required int sectionId,
    required int subjectId,
  }) async {
    return await repository.updateContent(
      contentId: contentId,
      title: title,
      subjectId: subjectId,
      sectionId: sectionId,
    );
  }
}

class DeleteContent {
  final ContentRepository repository;

  DeleteContent(this.repository);

  Future<Either<Failure, void>> call(int contentId) async {
    return await repository.deleteContent(contentId);
  }
}
