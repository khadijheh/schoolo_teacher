import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:schoolo_teacher/core/utils/constants.dart';
import 'package:schoolo_teacher/core/utils/size_config.dart';
import 'package:schoolo_teacher/core/widgets/space_widget.dart';
import 'package:schoolo_teacher/features/contentManagement/data/models/content_model.dart';

class ContentCard extends StatelessWidget {
  final ContentModel content;
  final Function() onTap;
  final Function() onEdit;
  final Function() onDelete;
  final int index;

  const ContentCard({
    super.key,
    required this.content,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: EdgeInsets.all(SizeConfig.defualtSize! * 0.5),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    // ignore: deprecated_member_use
                    secondaryColor.withOpacity(0.2),
                    // ignore: deprecated_member_use
                    primaryColor.withOpacity(0.05),
                  ],
                ),
              ),
              child: Padding(
                padding: EdgeInsets.all(SizeConfig.defualtSize! * 1.5),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      width: double.infinity,
                      height: SizeConfig.defualtSize! * 11.5,
                      decoration: BoxDecoration(
                        // ignore: deprecated_member_use
                        color: primaryColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Center(
                        child: Icon(
                          _getContentIcon(content),
                          size: SizeConfig.defualtSize! * 5,
                          color: primaryColor,
                        ),
                      ),
                    ),
                    const VerticalSpace(1.5),
                    Text(
                      content.title,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: SizeConfig.screenWidth! / 25,
                        color: primaryColor,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              top: SizeConfig.defualtSize!*0.8,
              right: SizeConfig.defualtSize!*0.8,
              child: PopupMenuButton<String>(
                icon: Icon(Icons.more_vert, color: Colors.grey[600]),
                itemBuilder: (context) => [
                  PopupMenuItem(
                    value: 'edit',
                    child: Row(
                      children: [
                        Icon(Icons.edit, color: primaryColor),
                        const HorizontalSpace(1),
                        Text('Edit'.tr()),
                      ],
                    ),
                  ),
                  PopupMenuItem(
                    value: 'delete',
                    child: Row(
                      children: [
                        Icon(Icons.delete, color: Colors.red),
                        const HorizontalSpace(1),
                        Text('Delete'.tr()),
                      ],
                    ),
                  ),
                ],
                onSelected: (value) {
                  if (value == 'edit') onEdit();
                  if (value == 'delete') onDelete();
                },
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: (100 * index).ms);
  }

  IconData _getContentIcon(ContentModel content) {
    if (content.attachments.isEmpty) return Icons.insert_drive_file;

    final firstAttachment = content.attachments.first.file.toLowerCase();
    if (firstAttachment.endsWith('.jpg') ||
        firstAttachment.endsWith('.jpeg') ||
        firstAttachment.endsWith('.png')) {
      return Icons.image;
    } else if (firstAttachment.endsWith('.mp4') ||
        firstAttachment.endsWith('.mov')) {
      return Icons.videocam;
    } else if (firstAttachment.endsWith('.pdf')) {
      return Icons.picture_as_pdf;
    }
    return Icons.insert_drive_file;
  }
}
