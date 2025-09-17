// lib/features/subject/data/models/subject_model.dart
import 'package:flutter/material.dart';
import 'package:schoolo_teacher/core/utils/api_config.dart';
import 'package:schoolo_teacher/core/utils/constants.dart';

class SubjectModel {
  final int id;
  final String name;
  final String description;
  final String? streamType;
  final bool isActive;
  final String? pdfFile;
  final int ?classObj;
  final int? section;
  final String ?classObjName;
  final String? sectionName;
  final String? streamTypeDisplay;

  final int? defaultWeeklyLessons;
  final int ?iconId;
  final String? urlIcon;

  SubjectModel({
    required this.id,
    required this.name,
    required this.description,
    required this.streamType,
    required this.isActive,
    required this.pdfFile,
    required this.classObj,
    required this.section,
    required this.classObjName,
    required this.sectionName,
    required this.streamTypeDisplay,
    required this.defaultWeeklyLessons,
    required this.iconId,
    required this.urlIcon,
  });

  factory SubjectModel.fromJson(Map<String, dynamic> json) {
     String filePath = json['icon_url'] ?? '';
    debugPrint('Original file path: $filePath');
    
    if (!filePath.startsWith('http') && !filePath.startsWith('https')) {
        filePath = '${ApiConfig.icon}$filePath';
    }
    else if (filePath.contains('127.0.0.1')) {
        filePath = filePath.replaceAll('127.0.0.1',base);
    }
    
    return SubjectModel(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      streamType: json['stream_type'],
      isActive: json['is_active'],
      pdfFile: json['pdf_file'],
      classObj: json['class_obj'],
      section: json['section'],
      classObjName: json['class_obj_name'],
      sectionName: json['section_name'],
      streamTypeDisplay: json['stream_type_display'],
      defaultWeeklyLessons: json['default_weekly_lessons'],
      iconId: json["icon"] ?? 0, // معالجة القيم null
    urlIcon: filePath );
  }
}
