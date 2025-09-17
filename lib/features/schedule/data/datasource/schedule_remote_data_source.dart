// features/schedule/data/datasource/schedule_remote_data_source.dart
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:schoolo_teacher/core/error/exception.dart';
import 'package:schoolo_teacher/core/network/dio_client.dart';
import 'package:schoolo_teacher/core/utils/api_config.dart';
import 'package:schoolo_teacher/features/schedule/data/model/schedule_model.dart';

abstract class ScheduleRemoteDataSource {
  Future<List<ScheduleModel>> getTeacherSchedule();
  Future<ScheduleModel> getScheduleDetails(int scheduleId);
}

class ScheduleRemoteDataSourceImpl implements ScheduleRemoteDataSource {
  final DioClient dioClient;

  ScheduleRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<List<ScheduleModel>> getTeacherSchedule() async {
    try {
      String? token;

      debugPrint('Fetching teacher schedule from API');
      final response = await dioClient.gett(
        ApiConfig.schedulelist,
        options: Options(headers: {'Authorization': 'Bearer ${token}.'}),
      );
      debugPrint('Schedule API Response: ${response.data}');
      if (response.statusCode == 200) {
        debugPrint('Failed to fetch schedule: ${response.data}');
        debugPrint('Failed to fetch schedule: ${response.statusCode}');
      }
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((item) => ScheduleModel.fromJson(item)).toList();
      } else {
        debugPrint('Failed to fetch schedule: ${response.statusCode}');
        throw ServerException(message: 'Failed to fetch schedule');
      }
    } on DioException catch (e) {
      debugPrint('DioError in getTeacherSchedule: ${e.message}');
      throw ServerException(message: e.message ?? 'Network error');
    }
  }

  @override
  Future<ScheduleModel> getScheduleDetails(int scheduleId) async {
    try {
      debugPrint('Fetching schedule details for ID: $scheduleId');
      final response = await dioClient.get('${ApiConfig.schedule}$scheduleId/');
      debugPrint('Schedule Details Response: ${response.data}');

      if (response.statusCode == 200) {
        return ScheduleModel.fromJson(response.data);
      } else {
        debugPrint('Failed to fetch schedule details: ${response.statusCode}');
        throw ServerException(message: 'Failed to fetch schedule details');
      }
    } on DioException catch (e) {
      debugPrint('DioError in getScheduleDetails: ${e.message}');
      throw ServerException(message: e.message ?? 'Network error');
    }
  }
}
