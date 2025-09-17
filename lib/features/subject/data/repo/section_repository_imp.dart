import 'package:schoolo_teacher/features/subject/data/datasource/section_remote_data_source.dart';
import 'package:schoolo_teacher/features/subject/data/models/section_model.dart';
import 'package:schoolo_teacher/features/subject/domain/repo/section_repository.dart';

class SectionRepositoryImpl implements SectionRepository {
  final SectionRemoteDataSource remoteDataSource;

  SectionRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<SectionModel>> getSectionsByClass(int classId) async {
    return await remoteDataSource.getSectionsByClass(classId);
  }
}