// content_repository.dart
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:schoolo_teacher/core/error/failure.dart';
import 'package:schoolo_teacher/features/contentManagement/domain/entities/content_entity.dart';

abstract class ContentRepository {
  Future<Either<Failure, List<ContentEntity>>> getSectionContents(
    int sectionId,
    int classId,
    int subjectId,
  );

  Future<Either<Failure, ContentEntity>> createContent({
    required int subjectId,
    required int sectionId,
    required String title,
    String? description,
    List<File>? files,
  });

  Future<Either<Failure, ContentEntity>> updateContent({
     required int contentId,
    required String title,
    required int sectionId,
    required int subjectId,
  });

  Future<Either<Failure, void>> deleteContent(int contentId);
}