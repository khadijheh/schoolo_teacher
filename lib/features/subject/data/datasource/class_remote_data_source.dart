// import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';
// import 'package:schoolo_teacher/core/network/dio_client.dart';
// import 'package:schoolo_teacher/core/utils/api_config.dart';
// import 'package:schoolo_teacher/features/subject/data/models/class_model.dart';

// abstract class ClassRemoteDataSource {
//   Future<List<ClassModel>> getClassesBySubject(int subjectId);
// }

// class ClassRemoteDataSourceImpl implements ClassRemoteDataSource {
//   final DioClient dioClient;

//   ClassRemoteDataSourceImpl({required this.dioClient});

//   @override
//   Future<List<ClassModel>> getClassesBySubject(int subjectId) async {
//     String? accessToken;
//     try {
//       debugPrint('Fetching classes for subject ID: $subjectId');
//       final response = await dioClient.gett(
//         ApiConfig.classLevels,
//         queryParams: {'subject_id': subjectId},
//         options: Options(headers: {'Authorization': 'Bearer $accessToken'}),
//       );

//       debugPrint('Classes API response: ${response.data}');

//       return (response.data as List)
//           .map((json) => ClassModel.fromJson(json))
//           .toList();
//     } catch (e) {
//       debugPrint('Error fetching classes: ${e.toString()}');
//       rethrow;
//     }
//   }
// } 
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:schoolo_teacher/core/network/dio_client.dart';
import 'package:schoolo_teacher/core/utils/api_config.dart';
import 'package:schoolo_teacher/features/subject/data/models/class_model.dart';

abstract class ClassRemoteDataSource {
  Future<List<ClassModel>> getClassesBySubject(int subjectId);
}

class ClassRemoteDataSourceImpl implements ClassRemoteDataSource {
  final DioClient dioClient;

  ClassRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<List<ClassModel>> getClassesBySubject(int subjectId) async {
    String? accessToken;
    try {
      debugPrint('Fetching classes for subject ID: $subjectId');
      final response = await dioClient.gett(
        ApiConfig.classLevels,
        queryParams: {'subject_id': subjectId},
        options: Options(headers: {'Authorization': 'Bearer $accessToken'}),
      );

      debugPrint('Classes API response: ${response.data}');

      // استخراج القائمة من الكائن الرئيسي
      final classesList = response.data['classes'] as List;
      
      return classesList
          .map((json) => ClassModel.fromJson(json))
          .toList();
    } catch (e) {
      debugPrint('Error fetching classes: ${e.toString()}');
      rethrow;
    }
  }
}
