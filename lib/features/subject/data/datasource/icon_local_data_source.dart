// features/subject/data/datasource/icon_local_data_source.dart
import 'package:shared_preferences/shared_preferences.dart';
import 'package:schoolo_teacher/features/subject/data/models/icon_model.dart';

abstract class IconLocalDataSource {
  Future<List<IconModel>> getCachedIcons();
  Future<IconModel?> getCachedIconById(int id);
  Future<void> cacheIcons(List<IconModel> icons);
}

class IconLocalDataSourceImpl implements IconLocalDataSource {
  final SharedPreferences sharedPreferences;

  IconLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<List<IconModel>> getCachedIcons() async {
    // سيتم تنفيذ التخزين المحلي هنا
    return [];
  }

  @override
  Future<IconModel?> getCachedIconById(int id) async {
    // سيتم تنفيذ التخزين المحلي هنا
    return null;
  }

  @override
  Future<void> cacheIcons(List<IconModel> icons) async {
    // سيتم تنفيذ التخزين المحلي هنا
  }
}