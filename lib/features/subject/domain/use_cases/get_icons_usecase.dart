// features/subject/domain/usecases/get_icons_usecase.dart
import 'package:schoolo_teacher/features/subject/data/models/icon_model.dart';
import 'package:schoolo_teacher/features/subject/domain/repo/icon_repository.dart';

class GetIconsUseCase {
  final IconRepository repository;

  GetIconsUseCase(this.repository);

  Future<List<IconModel>> call() async {
    return await repository.getIcons();
  }
}

// features/subject/domain/usecases/get_icon_by_id_usecase.dart
class GetIconByIdUseCase {
  final IconRepository repository;

  GetIconByIdUseCase(this.repository);

  Future<IconModel> call(int id) async {
    return await repository.getIconById(id);
  }
}