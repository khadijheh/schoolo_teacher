import 'package:dartz/dartz.dart';
import 'package:schoolo_teacher/core/error/failure.dart';
import 'package:schoolo_teacher/features/auth/data/models/auth_model.dart';

abstract class ProfileRepository {
  Future<Either<Failure, TeacherModel>> getTeacherProfile(String accessToken);
  Future<Either<Failure, TeacherModel>> completeProfile(
    TeacherModel teacher,
    String accessToken,
  );
}
