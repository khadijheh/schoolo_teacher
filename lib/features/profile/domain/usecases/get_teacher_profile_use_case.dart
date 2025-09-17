import 'package:dartz/dartz.dart';
import 'package:schoolo_teacher/core/error/failure.dart';
import 'package:schoolo_teacher/features/auth/data/models/auth_model.dart';
import 'package:schoolo_teacher/features/profile/domain/repo/TeacherRepository.dart';

class GetTeacherProfileUseCase {
  final ProfileRepository repository;

  GetTeacherProfileUseCase(this.repository);

  Future<Either<Failure, TeacherModel>> call(String accessToken) async {
    return await repository.getTeacherProfile(accessToken);
  }
}
