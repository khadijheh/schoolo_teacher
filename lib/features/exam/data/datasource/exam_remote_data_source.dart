import 'package:dio/dio.dart';
import 'package:schoolo_teacher/core/error/exception.dart';
import 'package:schoolo_teacher/core/network/dio_client.dart';
import 'package:schoolo_teacher/core/utils/api_config.dart';
import 'package:schoolo_teacher/features/exam/data/model/exam_model.dart';

abstract class ExamRemoteDataSource {
  Future<List<ExamModel>> getExamsBySubjectAndClass({
    required int subjectId,
    required int classId,
    required int? sectionId,
  });
  Future<void> markExamAsConducted(int examId);
}

class ExamRemoteDataSourceImpl implements ExamRemoteDataSource {
  final DioClient dioClient;

  ExamRemoteDataSourceImpl({required this.dioClient});
@override
Future<List<ExamModel>> getExamsBySubjectAndClass({
  required int subjectId,
  required int classId,
  required int? sectionId,
}) async {
  String? accessToken;
  try {
    // 1. جلب جميع الامتحانات للمادة والصف (بغض النظر عن الشعبة)
    final response = await dioClient.gett(
      ApiConfig.exam,
      queryParams: {
        'subject_id': subjectId,
        'target_class_id': classId,
      },
      options: Options(headers: {'Authorization': 'Bearer $accessToken'}),
    );

    // 2. تحويل البيانات إلى List<ExamModel>
    List<ExamModel> allExams = [];
    if (response.data is List) {
      allExams = (response.data as List)
          .map((json) => ExamModel.fromJson(json))
          .toList();
    }
    print('Fetched ${response.data} exams before filtering');

    print('Fetched ${allExams.length} exams before filtering');

    // 3. التصفية المحلية بناءً على sectionId
    final filteredExams = allExams.where((exam) {
      // الامتحانات العامة (لجميع الشعب)
      final bool isGeneralExam = exam.targetSection == null;
      
      // الامتحانات المخصصة للشعبة الحالية (إذا كانت sectionId != null)
      final bool isForCurrentSection = exam.targetSection == sectionId;
      
      return isGeneralExam || (sectionId != null && isForCurrentSection);
    }).toList();

    print('After filtering: ${filteredExams.length} exams');
    return filteredExams;

  } on DioException catch (e) {
    print('Error fetching exams: ${e.message}');
    throw ServerException(message: e.message ?? 'Network error');
  }
}
  @override
  // Future<List<ExamModel>> getExamsBySubjectAndClass({
  //   required int subjectId,
  //   required int classId,
  //   required int? sectionId,
  // }) async {
  //   String? accessToken;
  //   try {
  //     final Map<String, dynamic> queryParams = {
  //       'subject_id': subjectId,
  //       'target_class_id': classId,
  //     };
  //     final response = await dioClient.gett(
  //       ApiConfig.exam,
  //       queryParams: queryParams,
  //       options: Options(headers: {'Authorization': 'Bearer $accessToken'}),
  //     );
  //     List<ExamModel> allExams = [];
  //     if (response.data is List) {
  //       allExams = (response.data as List)
  //           .map((json) => ExamModel.fromJson(json))
  //           .toList();
  //     }
  //     print('ExamRemoteDataSourceImpl: Received response: ${response.data}');
  //     if (sectionId != null) {
  //       final responseSection = await dioClient.gett(
  //         ApiConfig.exam,
  //         queryParams: {
          
  //           'target_section_id': sectionId,
  //         },
  //         options: Options(headers: {'Authorization': 'Bearer $accessToken'}),
  //       );

  //       if (responseSection.data is List) {
  //         allExams.addAll(
  //           (responseSection.data as List).map(
  //             (json) => ExamModel.fromJson(json),
  //           ),
  //         );
  //                     print('ExamRemoteDataSourceImpl: Received response: ${responseSection}');

  //       }
        
  //     }

  //     return allExams.toSet().toList();

  //   } on DioException catch (e) {
  //     print('ExamRemoteDataSourceImpl: Error fetching exams: ${e.message}');
  //     throw ServerException(message: e.message ?? 'Network error');
  //   }
  // }

  @override
  Future<void> markExamAsConducted(int examId) async {
    String? accessToken;
    try {
      final response = await dioClient.patch(
        '${ApiConfig.exam}$examId/conduct/',
        Options(headers: {'Authorization': 'Bearer $accessToken'}),
      );
      return response.data;
    } on DioException catch (e) {
      throw ServerException(
        message: e.message ?? 'Failed to mark exam as conducted',
      );
    }
  }
}
