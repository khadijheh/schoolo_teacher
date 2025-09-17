import 'dart:io';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:schoolo_teacher/core/utils/size_config.dart';
import 'package:schoolo_teacher/core/widgets/space_widget.dart';
import 'package:schoolo_teacher/features/contentManagement/presentation/widgets/file_item_card.dart';

class SelectedFilesList extends StatelessWidget {
  final List<File> files;
  final Function(File) onRemoveFile;
  final Function(File) onPreviewMedia;

  const SelectedFilesList({
    super.key,
    required this.files,
    required this.onRemoveFile,
    required this.onPreviewMedia,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'content.selected_items'.tr(),
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: SizeConfig.screenWidth! / 22,
            color: Colors.grey[700],
          ),
        ),
        const VerticalSpace(2),
        Wrap(
          spacing: SizeConfig.defualtSize! * 1.5,
          runSpacing: SizeConfig.defualtSize! * 1.5,
          children: files.map((file) => FileItemCard(
            file: file,
            onRemove: () => onRemoveFile(file),
            onPreview: () => onPreviewMedia(file),
          )).toList(),
        ),
      ],
    );
  }
}