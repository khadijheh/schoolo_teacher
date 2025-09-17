import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:schoolo_teacher/core/error/exception.dart';
import 'package:schoolo_teacher/core/network/dio_client.dart';
import 'package:schoolo_teacher/core/utils/api_config.dart';
import 'package:schoolo_teacher/features/contentManagement/data/models/content_attachment_model.dart';

abstract class AttachmentRemoteDataSource {
  Future<List<AttachmentModel>> getContentAttachments(int contentId);
  Future<AttachmentModel> addAttachment(FormData formData);
  Future<void> deleteAttachment(int attachmentId);
}

class AttachmentRemoteDataSourceImpl implements AttachmentRemoteDataSource {
  final DioClient dioClient;
    String? accessToken;

  AttachmentRemoteDataSourceImpl( {required this.dioClient,});
  @override
  Future<List<AttachmentModel>> getContentAttachments(int contentId) async {
    try {
      debugPrint('Fetching attachments for content ID: $contentId');
      final response = await dioClient.gett(
        '${ApiConfig.contentAttachments}?content=$contentId',
        options: Options(headers: {'Authorization': 'Bearer $accessToken'}),
      );
      return (response.data as List)
          .map((json) => AttachmentModel.fromJson(json))
          .toList();
    } on DioException catch (e) {
      debugPrint('Error fetching attachments: ${e.message}');
      throw ServerException(message: _handleDioError(e));
    }
  }
@override
Future<AttachmentModel> addAttachment(FormData formData) async {
  try {
   
    
    debugPrint('Form data fields: ${formData.fields}');
    debugPrint('Form data files: ${formData.files}');
    final response = await dioClient.postWithTokenn(
      ApiConfig.contentAttachments,
      formData,
     
    );
    dynamic responseData = response.data;
    if (responseData is List && responseData.isNotEmpty) {
      responseData = responseData.first; // أخذ أول عنصر إذا كان الرد قائمة
    }
  
    debugPrint('Attachment added successfully: ${response.data}');
    return AttachmentModel.fromJson(response.data);
  } on DioException catch (e) {
    debugPrint('Error adding attachment: ${e.message}');
    debugPrint('Response data: ${e.response?.data}');
    throw ServerException(message: e.response?.data['detail'] ?? e.message ?? 'Attachment upload failed');
  }
}
  // @override
  // Future<AttachmentModel> addAttachment(formData) async {
  //   try {
  //     final response = await dioClient.postWithToken(
  //       ApiConfig.contentAttachments,
  //       formData,
  //       Options(
  //         headers: {
  //           'Authorization': 'Bearer $accessToken',
  //           'Content-Type': 'multipart/form-data',
  //         },
  //       ),
  //     );

  //     debugPrint('Attachment added successfully: ${response.data}');
  //     return AttachmentModel.fromJson(response.data);
      
  //   } on DioException catch (e) {
  //     debugPrint('Error adding attachment: ${e.message}');
  //     throw ServerException(message: e.message);
  //   }
  // }

  @override
  Future<void> deleteAttachment(int attachmentId) async {
    try {
      debugPrint('Deleting attachment with ID: $attachmentId');

      await dioClient.delete(
        '${ApiConfig.contentAttachments}$attachmentId/',
        Options(headers: {'Authorization': 'Bearer $accessToken'}),
      );

      debugPrint('Attachment deleted successfully');
    } on DioException catch (e) {
      debugPrint('Error deleting attachment: ${e.message}');
      throw ServerException(message: _handleDioError(e));
    }
  }

  String _handleDioError(DioException e) {
    if (e.response?.data is Map && e.response?.data['detail'] != null) {
      return e.response?.data['detail'];
    }
    return e.message ?? 'An unexpected error occurred';
  }
}
