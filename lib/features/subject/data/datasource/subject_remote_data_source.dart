import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:schoolo_teacher/core/error/exception.dart';
import 'package:schoolo_teacher/core/network/dio_client.dart';
import 'package:schoolo_teacher/core/utils/api_config.dart';
import 'package:schoolo_teacher/features/subject/data/models/subject_model.dart';

abstract class SubjectRemoteDataSource {
  Future<List<SubjectModel>> getTeacherSubjects();
}

class SubjectRemoteDataSourceImpl implements SubjectRemoteDataSource {
  final DioClient dioClient;

  SubjectRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<List<SubjectModel>> getTeacherSubjects() async {
    String? accessToken;
    try {
      debugPrint(
        '[SubjectRemoteDataSource] Preparing to fetch teacher subjects...',
      );
      debugPrint(
        '[SubjectRemoteDataSource] Sending GET request to /api/subject/subjects/',
      );

      final response = await dioClient.gett(
        ApiConfig.teacherSubjects,
        options: Options(headers: {'Authorization': 'Bearer $accessToken'}),
      );

      debugPrint(
        '[SubjectRemoteDataSource] Response status code: ${response.statusCode}',
      );
      debugPrint(
        '[SubjectRemoteDataSource] Response data type: ${response.data.runtimeType}',
      );

      if (response.statusCode == 200) {
        debugPrint('[SubjectRemoteDataSource] Successfully fetched subjects');
        final subjects = (response.data as List).map((subjectJson) {
          debugPrint(
            '[SubjectRemoteDataSource] Parsing subject: ${subjectJson['name']}',
          );
          return SubjectModel.fromJson(subjectJson);
        }).toList();
        debugPrint(
          '[SubjectRemoteDataSource] Total subjects fetched: ${subjects.length}',
        );
        return subjects;
      } else {
        debugPrint(
          '[SubjectRemoteDataSource] Failed to load subjects. Status code: ${response.statusCode}',
        );
        throw ServerException(message: 'Failed to load subjects');
      }
    } on DioException catch (e) {
      debugPrint(
        '[SubjectRemoteDataSource] DioException occurred: ${e.message}',
      );
      debugPrint('[SubjectRemoteDataSource] Error type: ${e.type}');
      debugPrint(
        '[SubjectRemoteDataSource] Error response: ${e.response?.data}',
      );
      throw ServerException(message: e.message ?? 'Network error');
    } catch (e) {
      debugPrint('[SubjectRemoteDataSource] Unexpected error: $e');
      throw ServerException(message: 'Unexpected error');
    }
  }
}
