import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:schoolo_teacher/core/error/failure.dart';
import 'package:schoolo_teacher/core/network/dio_client.dart';
import 'package:schoolo_teacher/core/utils/api_config.dart';
import 'package:schoolo_teacher/features/auth/data/datasource/auth_local_datasource.dart';
import 'package:schoolo_teacher/features/auth/data/models/auth_model.dart';

abstract class ProfileRemoteDataSource {
  Future<Either<Failure, TeacherModel>> completeProfile(
    TeacherModel teacher,
    String accessToken,
  );
  Future<Either<Failure, TeacherModel>> getTeacherProfile(String accessToken);
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final DioClient dioClient;
  final AuthLocalDataSource localDataSource;

  ProfileRemoteDataSourceImpl({
    required this.dioClient,
    required this.localDataSource,
  });
@override
Future<Either<Failure, TeacherModel>> completeProfile(
  TeacherModel teacher,
  String accessToken,
) async {
  try {
    final requestData = {
      "address": teacher.roleinfo?.address,
      "availability": teacher.availability
          ?.map((a) => {"day_of_week": a.dayOfWeek})
          .toList(),
    };

    final response = await dioClient.put(
      ApiConfig.teacherProfile,
      requestData,
      Options(headers: {'Authorization': 'Bearer $accessToken'}),
    );

    if (response.statusCode != 200) {
      return Left(ServerFailure('Server returned ${response.statusCode}'));
    }
    
    // إنشاء TeacherModel من الاستجابة الكاملة
    final responseData = response.data;
    final updatedTeacher = TeacherModel.fromJson({
      ...teacher.toJson(), // البيانات الأساسية
      'role_info': { // بيانات role_info المحدثة
        'address': responseData['address'],
        'availability': responseData['availability'],
        'specialization': teacher.roleinfo?.specialization,
      }
    });

    return Right(updatedTeacher);
  } on DioException catch (e) {
    return Left(ServerFailure(e.response?.data?['message'] ?? e.message));
  }
}
// @override
// Future<Either<Failure, TeacherModel>> completeProfile(
//   TeacherModel teacher,
//   String accessToken,
// ) async {
//   try {
//     final requestData = {
//       "address": teacher.roleinfo?.address,
//       "availability": teacher.availability
//           ?.map((a) => {"day_of_week": a.dayOfWeek})
//           .toList(),
//     };

//     debugPrint('[AuthAPI] Sending data: $requestData');

//     final response = await dioClient.put(
//       ApiConfig.teacherProfile,
//       requestData,
//       Options(headers: {'Authorization': 'Bearer $accessToken'}),
//     );
    
//     debugPrint('API Response Status: ${response.statusCode}');
//     debugPrint('API Response Data: ${response.data}');

//     if (response.statusCode != 200) {
//       return Left(ServerFailure('Server returned ${response.statusCode}'));
//     }
    
//     if (response.data == null) {
//       return Left(ServerFailure('Empty response from server'));
//     }

//     // إنشاء TeacherModel جديد من البيانات المحدثة
//     // final updatedTeacher = TeacherModel.fromJson({
//     //   ...teacher.toJson(), // الحفاظ على البيانات الأصلية
//     //   'address': response.data['address'],
//     //   'availability': response.data['availability'],
//     // });
//     final updatedTeacher = TeacherModel.fromJson(response.data);


//     return Right(updatedTeacher);
//   } on DioException catch (e) {
//     debugPrint('[AuthAPI] Error: ${e.message}');
//     debugPrint('[AuthAPI] Response: ${e.response?.data}');
//     return Left(ServerFailure(e.response?.data?['message'] ?? e.message));
//   }
// }


  @override
  Future<Either<Failure, TeacherModel>> getTeacherProfile(
    String accessToken,
  ) async {
    try {
      debugPrint('[ProfileRemoteDS] Fetching teacher profile with token');

      final response = await dioClient.gett(
        ApiConfig.registerTeacher,
        options: Options(headers: {'Authorization': 'Bearer $accessToken'}),
      );

      debugPrint('Raw API response: ${response.data}');
      debugPrint('Response type: ${response.data.runtimeType}');
      debugPrint('[ProfileRemoteDS] Profile fetched successfully');
      return Right(TeacherModel.fromJson(response.data));
    } on DioException catch (e) {
      debugPrint('[ProfileRemoteDS] Error fetching profile: ${e.message}');
      return Left(ServerFailure(e.message ?? 'Failed to fetch profile'));
    }
  }
}
