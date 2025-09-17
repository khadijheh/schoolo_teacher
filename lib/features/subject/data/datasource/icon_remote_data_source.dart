// features/subject/data/datasource/icon_remote_data_source.dart
import 'package:schoolo_teacher/core/network/dio_client.dart';
import 'package:schoolo_teacher/core/utils/api_config.dart';
import 'package:schoolo_teacher/features/subject/data/models/icon_model.dart';

abstract class IconRemoteDataSource {
  Future<List<IconModel>> getIcons();
  Future<IconModel> getIconById(int id);
}

class IconRemoteDataSourceImpl implements IconRemoteDataSource {
  final DioClient dioClient;

  IconRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<List<IconModel>> getIcons() async {
    try {
      final response = await dioClient.get(ApiConfig.icon);
      final List<dynamic> data = response.data;
      return data.map((json) => IconModel.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to load icons: $e');
    }
  }

  @override
  Future<IconModel> getIconById(int id) async {
    try {
      final response = await dioClient.get('${ApiConfig.icon}$id/');
      return IconModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to load icon: $e');
    }
  }
}