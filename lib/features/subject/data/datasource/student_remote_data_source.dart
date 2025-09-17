// features/student/data/datasource/student_remote_data_source.dart
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:schoolo_teacher/core/network/dio_client.dart';
import 'package:schoolo_teacher/core/utils/api_config.dart';
import 'package:schoolo_teacher/features/subject/data/models/student_model.dart';

abstract class StudentRemoteDataSource {
  Future<List<StudentModel>> getStudentsBySection({
    required int classId,
    required int sectionId,
  });
}

class StudentRemoteDataSourceImpl implements StudentRemoteDataSource {
  final DioClient dioClient;

  StudentRemoteDataSourceImpl({required this.dioClient});
 @override
  Future<List<StudentModel>> getStudentsBySection({
    required int classId,
    required int sectionId,
  }) async {
    String? accessToken;
    try {
      debugPrint(
        '>>> [DEBUG] Fetching students for class: $classId, section: $sectionId',
      );
      final response = await dioClient.gett(
        ApiConfig.allStudents,
        options: Options(headers: {'Authorization': 'Bearer $accessToken'}),

        queryParams: {'class_id': classId, 'section_id': sectionId},
      );

      debugPrint('>>> [DEBUG] Students API response: ${response.data}');

      if (response.data is List) {
        return (response.data as List)
            .map((studentJson) => StudentModel.fromJson(studentJson))
            .toList();
      }
      throw Exception('Invalid response format');
    } catch (e) {
      debugPrint('>>> [ERROR] Failed to fetch students: $e');
      rethrow;
    }
  }

}