import 'package:dartz/dartz.dart';
import 'package:schoolo_teacher/core/error/failure.dart';
import 'package:schoolo_teacher/features/Announcement/data/model/announcement_model.dart';

abstract class AnnouncementRepository {
  Future<Either<Failure, List<AnnouncementModel>>> getAnnouncements();
}