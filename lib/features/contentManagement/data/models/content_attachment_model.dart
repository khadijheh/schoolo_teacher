import 'package:flutter/material.dart';
import 'package:schoolo_teacher/core/utils/api_config.dart';
import 'package:schoolo_teacher/core/utils/constants.dart';
import 'package:schoolo_teacher/features/contentManagement/domain/entities/attachment_entity.dart';

class AttachmentModel {
  final int id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String attachmentType;
  final String? textContent;
  final String? linkUrl;
  final String file;
  final int? fileSize;
  final String? description;
  final int contentId;
  final String? fileName;

  AttachmentModel({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.attachmentType,
    this.textContent,
    this.linkUrl,
    required this.file,
    this.fileSize,
    this.description,
    required this.contentId,
    this.fileName,
  });
factory AttachmentModel.fromJson(dynamic json) {  
    if (json is List) {
        json = json.first;
    }
    
    String filePath = json['file'] ?? '';
    debugPrint('Original file path: $filePath');
    
    // إذا كان المسار يحتوي على اسم الملف فقط (بدون النطاق الكامل)
    if (!filePath.startsWith('http') && !filePath.startsWith('https')) {
        // أضف النطاق الأساسي للملفات
        filePath = '${ApiConfig.subjectContentAttachments}$filePath';
    }
    // إذا كان المسار يحتوي على 127.0.0.1 (للمحاكي)
    else if (filePath.contains('127.0.0.1')) {
        // استبدل 127.0.0.1 بعنوان المحاكي المناسب
        filePath = filePath.replaceAll('127.0.0.1', base);
    }
    
    return AttachmentModel(
        id: json['id'],
        createdAt: DateTime.parse(json['created_at']),
        updatedAt: DateTime.parse(json['updated_at']),
        attachmentType: json['attachment_type'] ?? 'file',
        textContent: json['text_content'],
        linkUrl: json['link_url'],
        file: filePath, // استخدام المسار المصحح
        fileSize: json['file_size'] as int?,
        description: json['description'],
        contentId: json['content'],
        fileName: json['file_name'] ?? json['file']?.split('/').last,
    );
}
  // factory AttachmentModel.fromJson(dynamic json) {  
  //    if (json is List) {
  //   json = json.first;
  // }
  //   String file = json['file']?.split('/').last;
  //   debugPrint('Original file path: ${json['file']}');
  // if (!file.startsWith('http') && !file.startsWith('https')) {
  //   file= '${ApiConfig.subjectContentAttachments}$file';
  // }

    
  //   return AttachmentModel(
  //     id: json['id'],
  //     createdAt: DateTime.parse(json['created_at']),
  //     updatedAt: DateTime.parse(json['updated_at']),
  //     attachmentType: json['attachment_type'] ?? 'file',
  //     textContent: json['text_content'],
  //     linkUrl: json['link_url'],
  //     file: file,
  //     fileSize: json['file_size'] as int?,
  //     description: json['description'],
  //     contentId: json['content'],
  //     fileName: json['file_name'] ?? json['file']?.split('/').last,
  //   );
  // }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
      'attachment_type': attachmentType,
      'text_content': textContent,
      'link_url': linkUrl,
      'file': file,
      'file_size': fileSize,
      'file_name': fileName,
      'description': description,
      'content': contentId,
    };
  }

  AttachmentEntity toEntity() {
    return AttachmentEntity(
      id: id,
      fileUrl: file,
      fileName: fileName ?? file.split('/').last,
      fileSize: fileSize ?? 0,
      description: description,
      contentId: contentId,
      attachmentType: attachmentType,
      createdAt: createdAt,
    );
  }

  static AttachmentModel fromEntity(AttachmentEntity entity) {
    return AttachmentModel(
      id: entity.id,
      createdAt: entity.createdAt,
      updatedAt: entity.createdAt,
      attachmentType: entity.attachmentType ?? 'file',
      file: entity.fileUrl,
      fileName: entity.fileName,
      fileSize: entity.fileSize,
      description: entity.description,
      contentId: entity.contentId,
    );
  }
}