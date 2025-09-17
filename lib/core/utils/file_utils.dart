import 'dart:io';
import 'package:flutter/material.dart'; // For IconData
import 'package:easy_localization/easy_localization.dart'; // For .tr()

// Enum for ContentType (assuming this is in your content_model.dart)
 enum ContentType { image, video, pdf, text, other }

class FileUtils {
  static IconData getFileIcon(String fileName) {
    final ext = fileName.split('.').last.toLowerCase();
    if (ext == 'pdf') return Icons.picture_as_pdf;
    if (ext == 'doc' || ext == 'docx') return Icons.description;
    if (ext == 'xls' || ext == 'xlsx') return Icons.table_chart;
    if (ext == 'ppt' || ext == 'pptx') return Icons.slideshow;
    if (ext == 'txt') return Icons.text_fields;
    return Icons.insert_drive_file;
  }

  static String getFileTypeText(File file) {
    final ext = file.path.split('.').last.toLowerCase();
    if (['jpg', 'png', 'jpeg'].contains(ext)) return 'content.type_image'.tr();
    if (['mp4', 'mov'].contains(ext)) return 'content.type_video'.tr();
    if (ext == 'pdf') return 'content.type_pdf'.tr();
    if (ext == 'txt') return 'content.type_text'.tr();
    return 'content.type_other'.tr();
  }

  // You would need to pass ContentType enum or define it here if it's not global
  // Assuming ContentType is in content_model.dart
  static ContentType determineContentType(List<File> selectedFiles) {
    if (selectedFiles.isEmpty) return ContentType.other;

    final types = selectedFiles.map((file) {
      final path = file.path.toLowerCase();
      if (path.endsWith('.jpg') || path.endsWith('.jpeg') || path.endsWith('.png')) {
        return ContentType.image;
      } else if (path.endsWith('.mp4') || path.endsWith('.mov')) {
        return ContentType.video;
      } else if (path.endsWith('.pdf')) {
        return ContentType.pdf;
      } else if (path.endsWith('.txt')) {
        return ContentType.text;
      }
      return ContentType.other;
    }).toSet();

    if (types.length == 1) return types.first;
    return ContentType.other;
  }
}