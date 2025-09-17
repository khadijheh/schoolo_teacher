import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:schoolo_teacher/core/network/dio_client.dart';
import 'package:schoolo_teacher/core/utils/api_config.dart';
import 'package:schoolo_teacher/features/subject/data/models/section_model.dart';

abstract class SectionRemoteDataSource {
  Future<List<SectionModel>> getSectionsByClass(int classId);
}

class SectionRemoteDataSourceImpl implements SectionRemoteDataSource {
  final DioClient dioClient;

  SectionRemoteDataSourceImpl({required this.dioClient});

  // @override
  // Future<List<SectionModel>> getSectionsByClass(int classId) async {
  //   String? accessToken;

  //   final response = await dioClient.gett(
  //     '${ApiConfig.classLevels}$classId/show-sections/',

  //     options: Options(headers: {'Authorization': 'Bearer $accessToken'}),
  //   );
  //   debugPrint("API Response: ${response.data}");

  //   return (response.data as List)
  //       .map((json) => SectionModel.fromJson(json))
  //       .toList();
  // }
  @override
  Future<List<SectionModel>> getSectionsByClass(int classId) async {
    try {
      String? accessToken;

      final response = await dioClient.gett(
        options: Options(headers: {'Authorization': 'Bearer $accessToken'}),

        ApiConfig.sections,
      );

      debugPrint("API Response: ${response.data}");

     
      final sectionsData = response.data['sections'] as List;

      return sectionsData.map((json) => SectionModel.fromJson(json)).toList();
    } catch (e) {
      debugPrint("Error fetching sections: $e");
      throw Exception('Failed to load sections: $e');
    }
  }
}
