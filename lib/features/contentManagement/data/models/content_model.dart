// import 'dart:io';

// import 'package:equatable/equatable.dart';
// import 'package:flutter/material.dart';
// import 'package:schoolo_teacher/features/contentManagemeny/domain/entities/content_entity.dart';
// import 'content_attachment_model.dart';

// enum ContentType { image, video, pdf, other }

// class ContentModel extends Equatable {
//   final int id;
//   final int subjectId;
//   final int teacherId;
//   final int sectionId;
//   final int classId;
//   final String title;
//   final String? description;
//   final ContentType type;
//   final DateTime createdAt;
//   final DateTime? updatedAt;
//   final String? subjectName;
//   final String? teacherName;
//   final String? className;
//   final String? sectionName;
//   final String? academicYearName;
//   final String? academicTermName;
//   final List<AttachmentModel> attachments;

// final List<File>? fileUrls;
//   const ContentModel({
//     this.fileUrls,
//     required this.id,
//     required this.subjectId,
//     required this.teacherId,
//     required this.sectionId,
//     required this.classId,
//     required this.title,
//     this.description,
//     required this.type,
//     required this.createdAt,
//     this.updatedAt,
//     this.subjectName,
//     this.teacherName,
//     this.className,
//     this.sectionName,
//     this.academicYearName,
//     this.academicTermName,
//     required this.attachments,
//   });
// factory ContentModel.fromEntity(ContentEntity entity) {
//   return ContentModel(
//     id: entity.id,
//     subjectId: entity.subjectId,
//     teacherId: entity.teacherId,
//     sectionId: entity.sectionId,
//     classId: entity.classId,
//     title: entity.title,
//     description: entity.description,
//     type: ContentType.values.firstWhere(
//       (e) => e.name.toLowerCase() == entity.type.toLowerCase(),
//       orElse: () => ContentType.other,
//     ),
//     createdAt: entity.createdAt,
//     updatedAt: entity.updatedAt,
//     subjectName: entity.subjectName,
//     teacherName: entity.teacherName,
//     className: entity.className,
//     sectionName: entity.sectionName,
//     academicYearName: entity.academicYearName,
//     academicTermName: entity.academicTermName,
//     attachments: entity.attachments.map((a) => AttachmentModel.fromEntity(a)).toList(),
//   );
// }
//   factory ContentModel.fromJson(Map<String, dynamic> json) {
//     try {
//       final attachments = (json['attachments'] as List? ?? [])
//           .map((a) => AttachmentModel.fromJson(a))
//           .toList();

//       return ContentModel(
//         id: json['id'] as int? ?? 0,
//         subjectId: json['subject'] as int? ?? 0,
//         teacherId: json['teacher'] as int? ?? 0,
//         sectionId: json['section'] as int? ?? 0,
//         classId: json['class_id'] as int? ?? 0,
//         title: json['title'] as String? ?? '',
//         description: json['description'] as String?,
//         type: _determineContentType(attachments),
//         createdAt: DateTime.parse(json['created_at'] as String? ?? DateTime.now().toString()),
//         updatedAt: json['updated_at'] != null
//             ? DateTime.parse(json['updated_at'] as String)
//             : null,
//         subjectName: json['subject_name'] as String?,
//         teacherName: json['teacher_name'] as String?,
//         className: json['class_name'] as String?,
//         sectionName: json['section_name'] as String?,
//         academicYearName: json['academic_year_name'] as String?,
//         academicTermName: json['academic_term_name'] as String?,
//         attachments: attachments,
//       );
//     } catch (e, stackTrace) {
//       debugPrint('Error parsing ContentModel: $e');
//       debugPrint('Stack trace: $stackTrace');
//       throw Exception('Failed to parse ContentModel: $e');
//     }
//   }

//   static ContentType _determineContentType(List<AttachmentModel> attachments) {
//     if (attachments.isEmpty) return ContentType.other;

//     final types = attachments.map((a) {
//       final file = a.file.toLowerCase();
//       if (file.endsWith('.jpg') || file.endsWith('.jpeg') || file.endsWith('.png')) {
//         return ContentType.image;
//       } else if (file.endsWith('.mp4') || file.endsWith('.mov')) {
//         return ContentType.video;
//       } else if (file.endsWith('.pdf')) {
//         return ContentType.pdf;
//       }
//       return ContentType.other;
//     }).toSet();

//     return types.length == 1 ? types.first : ContentType.other;
//   }

//   @override
//   List<Object?> get props => [
//     id, subjectId, teacherId, sectionId, classId,
//     title, description, type, createdAt, updatedAt,
//     subjectName, teacherName, className, sectionName,
//     academicYearName, academicTermName, attachments
//   ];
// }
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:schoolo_teacher/features/contentManagement/domain/entities/content_entity.dart';
import 'content_attachment_model.dart';

enum ContentType { image, video, pdf, other }

// ignore: must_be_immutable
class ContentModel extends Equatable {
  final int id;
  final int subjectId;
  final int? teacherId;
  final int sectionId;
  final int classId;
  final String title;
  String? description;
  final ContentType type;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final String? subjectName;
  final String? teacherName;
  final String? className;
  final String? sectionName;
  final String? academicYearName;
  final String? academicTermName;
  final List<AttachmentModel> attachments;

   ContentModel({
    required this.id,
    required this.subjectId,
    required this.teacherId,
    required this.sectionId,
    required this.classId,
    required this.title,
    this.description,
    required this.type,
    required this.createdAt,
    this.updatedAt,
    this.subjectName,
    this.teacherName,
    this.className,
    this.sectionName,
    this.academicYearName,
    this.academicTermName,
    required this.attachments,
  });

  factory ContentModel.fromEntity(ContentEntity entity) {
    return ContentModel(
      id: entity.id,
      subjectId: entity.subjectId,
      teacherId: entity.teacherId,
      sectionId: entity.sectionId,
      classId: entity.classId,
      title: entity.title,
      description: entity.description,
      type: ContentType.values.firstWhere(
        (e) => e.name.toLowerCase() == entity.type.toLowerCase(),
        orElse: () => ContentType.other,
      ),
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
      subjectName: entity.subjectName,
      teacherName: entity.teacherName,
      className: entity.className,
      sectionName: entity.sectionName,
      academicYearName: entity.academicYearName,
      academicTermName: entity.academicTermName,
      attachments: entity.attachments
          .map((a) => AttachmentModel.fromEntity(a))
          .toList(),
    );
  }

  factory ContentModel.fromJson(Map<String, dynamic> json) {
    try {
      debugPrint('Parsing content from JSON: $json');

      final attachments = (json['attachments'] as List? ?? [])
          .map((a) => AttachmentModel.fromJson(a))
          .toList();

      final content = ContentModel(
        id: json['id'] as int,
        subjectId: json['subject'] as int,
        teacherId: json['teacher'] as int,
        sectionId: json['section'] as int,
        classId: json['class_id'] as int,
        title: json['title'] as String,
        description: json['description'] as String?,
        type: _determineContentType(attachments),
        createdAt:json['created_at'] != null 
          ? DateTime.parse(json['created_at'] as String)
          : DateTime.now(),
        // DateTime.parse(json['created_at'] as String),
        updatedAt: json['updated_at'] != null
            ? DateTime.parse(json['updated_at'] as String)
            : null,
        subjectName: json['subject_name'] as String?,
        teacherName: json['teacher_name'] as String?,
        className: json['class_name'] as String?,
        sectionName: json['section_name'] as String?,
        academicYearName: json['academic_year_name'] as String?,
        academicTermName: json['academic_term_name'] as String?,
        attachments: attachments,
      );

      debugPrint('Content parsed successfully');
      return content;
    } catch (e, stackTrace) {
      debugPrint('Error parsing ContentModel: ${e.toString()}');
      debugPrint('Stack trace: $stackTrace');
      throw Exception('Failed to parse ContentModel: $e');
    }
  }

  static ContentType _determineContentType(List<AttachmentModel> attachments) {
    if (attachments.isEmpty) return ContentType.other;

    final types = attachments.map((a) {
      final file = a.file.toLowerCase();
      if (file.endsWith('.jpg') ||
          file.endsWith('.jpeg') ||
          file.endsWith('.png')) {
        return ContentType.image;
      } else if (file.endsWith('.mp4') || file.endsWith('.mov')) {
        return ContentType.video;
      } else if (file.endsWith('.pdf')) {
        return ContentType.pdf;
      }
      return ContentType.other;
    }).toSet();

    return types.length == 1 ? types.first : ContentType.other;
  }

  @override
  List<Object?> get props => [
    id,
    subjectId,
    teacherId,
    sectionId,
    classId,
    title,
    description,
    type,
    createdAt,
    updatedAt,
    subjectName,
    teacherName,
    className,
    sectionName,
    academicYearName,
    academicTermName,
    attachments,
  ];
}
