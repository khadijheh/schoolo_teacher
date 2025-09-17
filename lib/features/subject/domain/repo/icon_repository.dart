// features/subject/domain/repositories/icon_repository.dart
import 'package:schoolo_teacher/features/subject/data/models/icon_model.dart';

abstract class IconRepository {
  Future<List<IconModel>> getIcons();
  Future<IconModel> getIconById(int id);
}