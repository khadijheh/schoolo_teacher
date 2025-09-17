// features/student/data/repositories/student_repository_impl.dart
import 'package:schoolo_teacher/features/subject/data/datasource/student_remote_data_source.dart';
import 'package:schoolo_teacher/features/subject/data/models/student_model.dart';
import 'package:schoolo_teacher/features/subject/domain/repo/student_repository.dart';

class StudentRepositoryImpl implements StudentRepository {
  final StudentRemoteDataSource remoteDataSource;

  StudentRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<StudentModel>> getStudentsBySection({
    required int classId,
    required int sectionId,
  }) async {
    return await remoteDataSource.getStudentsBySection(
      classId: classId,
      sectionId: sectionId,
    );
  }
}
