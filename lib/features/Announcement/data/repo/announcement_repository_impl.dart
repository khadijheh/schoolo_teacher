import 'package:flutter/material.dart';
import 'package:schoolo_teacher/core/error/failure.dart';
import 'package:dartz/dartz.dart';
import 'package:schoolo_teacher/features/Announcement/data/datasourse/announcement_remote_data_source.dart';
import 'package:schoolo_teacher/features/Announcement/data/model/announcement_model.dart';
import 'package:schoolo_teacher/features/Announcement/domain/repo/announcement_repository.dart';

class AnnouncementRepositoryImpl implements AnnouncementRepository {
  final AnnouncementRemoteDataSource remoteDataSource;

  AnnouncementRepositoryImpl({required this.remoteDataSource});
  @override
  Future<Either<Failure, List<AnnouncementModel>>> getAnnouncements() async {
    try {
      debugPrint(
        'AnnouncementRepo: 1. Getting announcements from remote data source...',
      );
      final announcements = await remoteDataSource.getAnnouncements();
      debugPrint(
        'AnnouncementRepo: 2. Successfully got ${announcements.length} announcements',
      );
      return Right(announcements);
    } catch (e) {
      debugPrint('AnnouncementRepo Error: 1. $e');
      return Left(ServerFailure(e.toString()));
    }
  }
}
