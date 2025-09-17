import 'dart:io';
import 'package:flutter/material.dart';
import 'package:schoolo_teacher/core/utils/constants.dart';
import 'package:schoolo_teacher/core/utils/size_config.dart';

class FileItemCard extends StatelessWidget {
  final File file;
  final VoidCallback onRemove;
  final VoidCallback onPreview;

  const FileItemCard({
    super.key,
    required this.file,
    required this.onRemove,
    required this.onPreview,
  });

  @override
  Widget build(BuildContext context) {
    final fileName = file.path.split('/').last;
    final isImage = fileName.toLowerCase().endsWith('.jpg') ||
        fileName.toLowerCase().endsWith('.jpeg') ||
        fileName.toLowerCase().endsWith('.png');
    final isVideo = fileName.toLowerCase().endsWith('.mp4') ||
        fileName.toLowerCase().endsWith('.mov');

    return InkWell(
      onTap: onPreview,
      child: Container(
        width: SizeConfig.screenWidth! / 3,
        padding: EdgeInsets.all(SizeConfig.defualtSize! * 1),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey[300]!),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Stack(
              alignment: Alignment.topRight,
              children: [
                if (isImage)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.file(
                      file,
                      width: SizeConfig.defualtSize! * 8,
                      height: SizeConfig.defualtSize! * 8,
                      fit: BoxFit.cover,
                    ),
                  )
                else if (isVideo)
                  Container(
                    width: SizeConfig.defualtSize! * 8,
                    height: SizeConfig.defualtSize! * 8,
                    decoration: BoxDecoration(
                      color: primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Icon(
                        Icons.videocam_rounded,
                        size: SizeConfig.defualtSize! * 5,
                        color: primaryColor,
                      ),
                    ),
                  )
                else
                  Container(
                    width: SizeConfig.defualtSize! * 8,
                    height: SizeConfig.defualtSize! * 8,
                    decoration: BoxDecoration(
                      color: primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Icon(
                        _getFileIcon(fileName),
                        size: SizeConfig.defualtSize! * 5,
                        color: primaryColor,
                      ),
                    ),
                  ),
                Positioned(
                  top: -5,
                  right: -5,
                  child: IconButton(
                    icon: Container(
                      decoration: BoxDecoration(
                        color: Colors.red[400],
                        shape: BoxShape.circle,
                      ),
                      padding: EdgeInsets.all(SizeConfig.defualtSize! * 0.5),
                      child: Icon(
                        Icons.close_rounded,
                        size: SizeConfig.defualtSize! * 1.5,
                        color: Colors.white,
                      ),
                    ),
                    onPressed: onRemove,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              fileName,
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              style: TextStyle(fontSize: SizeConfig.screenWidth! / 28),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getFileIcon(String fileName) {
    final ext = fileName.split('.').last.toLowerCase();
    if (ext == 'pdf') return Icons.picture_as_pdf_rounded;
    if (ext == 'doc' || ext == 'docx') return Icons.description_rounded;
    if (ext == 'xls' || ext == 'xlsx') return Icons.table_chart_rounded;
    if (ext == 'ppt' || ext == 'pptx') return Icons.slideshow_rounded;
    if (ext == 'txt') return Icons.text_fields_rounded;
    return Icons.insert_drive_file_rounded;
  }
}