import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:schoolo_teacher/core/network/dio_client.dart';
import 'package:schoolo_teacher/core/utils/api_config.dart';
import 'package:schoolo_teacher/features/grade/data/model/grade_model.dart';

abstract class GradeRemoteDataSource {
  Future<List<GradeModel>> getGradesBySectionAndSubject({
    required int examId,
    required int sectionId,
    required int subjectId,
  });

  Future<GradeModel> addGrade({
    required int studentId,
    required int examId,
    required double score,
  });

  Future<void> addSectionGrades({
    required int examId,
    required int sectionId,
    required List<Map<String, dynamic>> grades,
  });

  Future<GradeModel> updateGrade({
    required int gradeId,
    required double score,
    required int studentId,
    required int examId,
  });

  Future<void> deleteGrade(int gradeId);
}

class GradeRemoteDataSourceImpl implements GradeRemoteDataSource {
  final DioClient dioClient;

  GradeRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<List<GradeModel>> getGradesBySectionAndSubject({
    required int examId,
    required int sectionId,
    required int subjectId,
  }) async {
    String? accessToken;
    debugPrint(
      '[RemoteDataSource] Fetching grades for section:$sectionId, subject:$subjectId',
    );

    try {
      final response = await dioClient.gett(
        ApiConfig.grade,
        queryParams: {'section_id': sectionId, 'subject_id': subjectId,'exam_id':examId},
        options: Options(headers: {'Authorization': 'Bearer $accessToken'}),
      );
      debugPrint('[RemoteDataSource] Received ${response.data.length} grades');

      return (response.data as List)
          .map((grade) => GradeModel.fromJson(grade))
          .toList();
    } catch (e) {
      debugPrint('[RemoteDataSource] Error fetching grades: $e');
      rethrow;
    }
  }

  @override
  Future<GradeModel> addGrade({
    required int studentId,
    required int examId,
    required double score,
  }) async {
    String? accessToken;
    debugPrint(
      '[RemoteDataSource] Adding grade - student:$studentId, exam:$examId, score:$score',
    );

    try {
      final response = await dioClient.postWithToken(ApiConfig.grade, {
        'student': studentId,
        'exam': examId,
        'score': score,
      }, Options(headers: {'Authorization': 'Bearer $accessToken'}));

      debugPrint(
        '[RemoteDataSource] Grade added successfully: ${response.data}',
      );
      return GradeModel.fromJson(response.data);
    } catch (e) {
      debugPrint('[RemoteDataSource] Error adding grade: $e');
      rethrow;
    }
  }

  @override
  Future<void> addSectionGrades({
    required int examId,
    required int sectionId,
    required List<Map<String, dynamic>> grades,
  }) async {
    String? accessToken;
    debugPrint(
      '[RemoteDataSource] Adding section grades - exam:$examId, section:$sectionId, ${grades.length} grades',
    );

    try {
      await dioClient.postWithToken(
        '${ApiConfig.grade}add_section_grades/$examId/$sectionId/',
        {'grades': grades},
        Options(headers: {'Authorization': 'Bearer $accessToken'}),
      );
      debugPrint('[RemoteDataSource] Section grades added successfully');
    } catch (e) {
      debugPrint('[RemoteDataSource] Error adding section grades: $e');
      rethrow;
    }
  }

  @override
  Future<GradeModel> updateGrade({
    required int gradeId,
    required double score,
    required int studentId,
    required int examId,
  }) async {
    String? accessToken;
    debugPrint('[RemoteDataSource] Updating grade:$gradeId with score:$score');

    try {
      final response = await dioClient.put(
        '${ApiConfig.grade}$gradeId/',
        {'score': score, "student": studentId, "exam": examId},
        Options(headers: {'Authorization': 'Bearer $accessToken'}),
      );
      debugPrint(
        '[RemoteDataSource] Grade updated successfully: ${response.data}',
      );
      return GradeModel.fromJson(response.data);
    } catch (e) {
      debugPrint('[RemoteDataSource] Error updating grade: $e');
      rethrow;
    }
  }

  @override
  Future<void> deleteGrade(int gradeId) async {
    String? accessToken;
    debugPrint('[RemoteDataSource] Deleting grade:$gradeId');

    try {
      await dioClient.delete(
        '${ApiConfig.grade}$gradeId/',
        Options(headers: {'Authorization': 'Bearer $accessToken'}),
      );
      debugPrint('[RemoteDataSource] Grade deleted successfully');
    } catch (e) {
      debugPrint('[RemoteDataSource] Error deleting grade: $e');
      rethrow;
    }
  }
}
