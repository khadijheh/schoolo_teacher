import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:schoolo_teacher/core/error/failure.dart';
import 'package:schoolo_teacher/features/auth/data/models/auth_model.dart';
import 'package:schoolo_teacher/features/profile/domain/repo/TeacherRepository.dart';

class CompleteProfileUseCase {
  final ProfileRepository repository;

  CompleteProfileUseCase(this.repository);

  Future<Either<Failure, TeacherModel>> call(
    TeacherModel teacher,
    String accessToken,
  ) async {
    debugPrint('[CompleteProfileUseCase] Executing with access token');
    return await repository.completeProfile(teacher, accessToken);
  }
}