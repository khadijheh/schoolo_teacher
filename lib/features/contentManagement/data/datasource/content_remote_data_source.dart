// content_remote_data_source.dart
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:schoolo_teacher/core/network/dio_client.dart';
import 'package:schoolo_teacher/core/utils/api_config.dart';

abstract class ContentRemoteDataSource {
  Future<List<Map<String, dynamic>>> getSectionContents(
    int sectionId,
    int classId,
    int subjectId,
  );

  Future<Map<String, dynamic>> createContent({
    required int subjectId,
    required int sectionId,
    required String title,
    String? description,
    List<File>? files,
  });

  Future<Map<String, dynamic>> updateContent({
    required int contentId,
    required String title,
    required int sectionId,
    required int subjectId,
  });

  Future<void> deleteContent(int contentId);

  Future<Map<String, dynamic>> getContent(int contentid);
}

class ContentRemoteDataSourceImpl implements ContentRemoteDataSource {
  final DioClient dioClient;
  String? accessToken;

  ContentRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<List<Map<String, dynamic>>> getSectionContents(
    int sectionId,
    int classId,
    int subjectId,
  ) async {
    debugPrint(
      'Fetching contents for: section=$sectionId, class=$classId, subject=$subjectId',
    );
    final response = await dioClient.gett(
      ApiConfig.subjectContent,
      queryParams: {
        'section_id': sectionId,
        'class_id': classId,
        'subject_id': subjectId,
      },
      options: Options(headers: {'Authorization': 'Bearer $accessToken'}),
    );
    debugPrint('Contents fetched successfully: ${response.data}');
    return List<Map<String, dynamic>>.from(response.data);
  }

  @override
  Future<Map<String, dynamic>> createContent({
    required int subjectId,
    required int sectionId,
    required String title,
    String? description,
    List<File>? files,
  }) async {
    debugPrint(
      'Creating new content with: subject=$subjectId, '
      'section=$sectionId, title=$title',
    );
    final formData = FormData.fromMap({
      'subject': subjectId,
      'section': sectionId,
      'title': title,
      if (description != null) 'description': description,
      if (files != null)
        'files': files
            .map((file) => MultipartFile.fromFileSync(file.path))
            .toList(),
    });

    final response = await dioClient.postWithToken(
      ApiConfig.subjectContent,
      formData,
      Options(headers: {'Authorization': 'Bearer $accessToken'}),
    );
    debugPrint('Content created successfully: ${response.data}');
    final contentData = response.data;
    if (contentData['attachments'] == null) {
      contentData['attachments'] = [];
    }

    return contentData;
  }

  @override
  Future<Map<String, dynamic>> updateContent({
    required int contentId,
    required int sectionId,
    required int subjectId,
    required String title,
    String? description,
  }) async {
    final formData = FormData.fromMap({
      'title': title,
      'section': sectionId,
      'subject': subjectId,
      if (description != null) 'description': description,
    });
    debugPrint('Updating content $contentId with title: $title');
    String? accessToken;
    final response = await dioClient.put(
      "${ApiConfig.subjectContent}$contentId/",
      formData,
      Options(headers: {'Authorization': 'Bearer $accessToken'}),
    );
    debugPrint('Content updated successfully: ${response.data}');
    return response.data;
  }

  @override
  Future<void> deleteContent(int contentId) async {
    await dioClient.delete(
      "${ApiConfig.subjectContent}$contentId/",
      Options(headers: {'Authorization': 'Bearer $accessToken'}),
    );
  }

  @override
  Future<Map<String, dynamic>> getContent(int contentid) async {
    debugPrint('Fetching contents for: content$contentid');
    final response = await dioClient.gett(
      '${ApiConfig.subjectContent}$contentid/',
      options: Options(headers: {'Authorization': 'Bearer $accessToken'}),
    );

    // Ensure attachments are properly parsed
    final contentData = response.data;
    if (contentData['attachments'] == null) {
      contentData['attachments'] = [];
    }
    debugPrint('Contents fetched successfully: ${response.data}');
    return Map<String, dynamic>.from(response.data);
  }
}
