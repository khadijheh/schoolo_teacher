import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:schoolo_teacher/core/network/dio_client.dart';
import 'package:schoolo_teacher/core/utils/api_config.dart';
import 'package:schoolo_teacher/features/Announcement/data/model/announcement_model.dart';
import 'package:schoolo_teacher/features/auth/data/datasource/auth_local_datasource.dart';

abstract class AnnouncementRemoteDataSource {
  Future<List<AnnouncementModel>> getAnnouncements();
}
class AnnouncementRemoteDataSourceImpl implements AnnouncementRemoteDataSource {
  final DioClient dioClient;
  final AuthLocalDataSource localDataSource;

  AnnouncementRemoteDataSourceImpl({
    required this.dioClient,
    required this.localDataSource,
  });

  @override
  Future<List<AnnouncementModel>> getAnnouncements() async {
    try {
      debugPrint('[RemoteDS] Fetching announcements from API');
      
      // الحصول على التوكن من المصدر المحلي
      final token = await localDataSource.getToken();
      if (token == null || token.access.isEmpty) {
        throw Exception('User is not authenticated');
      }

      final response = await dioClient.gett(
        ApiConfig.allAnnouncement,
        options: Options(headers: {
          'Authorization': 'Bearer ${token.access}'
        }),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => AnnouncementModel.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load announcements');
      }
    } catch (e) {
      debugPrint('[RemoteDS] Error fetching announcements: $e');
      rethrow;
    }
  }
}