// features/subject/data/repositories/icon_repository_impl.dart
import 'package:schoolo_teacher/features/subject/data/datasource/icon_local_data_source.dart';
import 'package:schoolo_teacher/features/subject/data/datasource/icon_remote_data_source.dart';
import 'package:schoolo_teacher/features/subject/data/models/icon_model.dart';
import 'package:schoolo_teacher/features/subject/domain/repo/icon_repository.dart';

class IconRepositoryImpl implements IconRepository {
  final IconRemoteDataSource remoteDataSource;
  final IconLocalDataSource localDataSource;

  IconRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<List<IconModel>> getIcons() async {
    try {
      final icons = await remoteDataSource.getIcons();
      await localDataSource.cacheIcons(icons);
      return icons;
    } catch (e) {
      final cachedIcons = await localDataSource.getCachedIcons();
      if (cachedIcons.isNotEmpty) {
        return cachedIcons;
      }
      rethrow;
    }
  }

  @override
  Future<IconModel> getIconById(int id) async {
    try {
      return await remoteDataSource.getIconById(id);
    } catch (e) {
      final cachedIcon = await localDataSource.getCachedIconById(id);
      if (cachedIcon != null) {
        return cachedIcon;
      }
      rethrow;
    }
  }

}