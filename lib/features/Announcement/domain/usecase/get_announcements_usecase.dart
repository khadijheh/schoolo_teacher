import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:schoolo_teacher/core/error/failure.dart';
import 'package:schoolo_teacher/features/Announcement/data/model/announcement_model.dart';
import 'package:schoolo_teacher/features/Announcement/domain/repo/announcement_repository.dart';

class GetAnnouncementsUseCase {
  final AnnouncementRepository repository;

  GetAnnouncementsUseCase({required this.repository});

  Future<Either<Failure, List<AnnouncementModel>>> call() async {
    debugPrint('Executing GetAnnouncementsUseCase...');
    return await repository.getAnnouncements();
  }
}