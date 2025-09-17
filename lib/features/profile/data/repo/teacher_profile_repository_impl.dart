import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:schoolo_teacher/core/error/failure.dart';
import 'package:schoolo_teacher/features/auth/data/datasource/auth_local_datasource.dart';
import 'package:schoolo_teacher/features/auth/data/models/auth_model.dart';
import 'package:schoolo_teacher/features/profile/data/datasource/teacher_profile_remote_datasource.dart';
import 'package:schoolo_teacher/features/profile/domain/repo/TeacherRepository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;

  ProfileRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

// @override
// Future<Either<Failure, TeacherModel>> completeProfile(
//   TeacherModel teacher,
//   String accessToken,
// ) async {
//   try {
//     final result = await remoteDataSource.completeProfile(teacher, accessToken);
//     return result.fold(
//       (failure) => Left(failure),
//       (updatedTeacher) async {
//             debugPrint('[ProfileRepo] Calling remote data source with token');

//         // دمج البيانات مع الاحتفاظ بالأصلية
//         // final mergedTeacher = updatedTeacher.copyWith(
//         //   roleinfo: RoleInfo(
//         //     address: updatedTeacher.roleinfo?.address,
//         //     availability: teacher.availability, // استخدم القيمة الأصلية دائمًا
//         //   ),
//         // );
//         await localDataSource.cacheTeacherProfile(updatedTeacher);
//         return Right(updatedTeacher);
//       },
//     );
//   } catch (e) {
//     return Left(ServerFailure('Failed to complete profile: ${e.toString()}'));
//   }
// }

@override
Future<Either<Failure, TeacherModel>> completeProfile(
  TeacherModel teacher,
  String accessToken,
) async {
  try {
    final result = await remoteDataSource.completeProfile(teacher, accessToken);
    return result.fold(
      (failure) => Left(failure),
      (updatedTeacher) async {
        // await localDataSource.cacheTeacherProfile(updatedTeacher);
        return Right(updatedTeacher); // استخدام البيانات المحدثة مباشرة
      },
    );
  } catch (e) {
    return Left(ServerFailure('Failed to complete profile: ${e.toString()}'));
  }
}


   @override
  Future<Either<Failure, TeacherModel>> getTeacherProfile(String accessToken) async {
        debugPrint('[ProfileRepo] Calling remote data source with token');

    try {
      final result = await remoteDataSource.getTeacherProfile(accessToken);
      return result.fold(
        (failure) => Left(failure),
        (teacher) async {
           debugPrint('[ProfileRepo] Teacher profile data: ${teacher.toJson()}'); 
          //  debugPrint('Availability data: ${teacher.availability?.map((e) => e.dayName).toList()}');
          await localDataSource.cacheTeacherProfile(teacher);
          return Right(teacher);
        },
      );
    } catch (e) {
      return Left(ServerFailure('Failed to get teacher profile: ${e.toString()}'));
    }
  }
}