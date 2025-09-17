import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:schoolo_teacher/core/network/dio_client.dart';
import 'package:schoolo_teacher/core/utils/constants.dart';
import 'package:schoolo_teacher/core/utils/size_config.dart';
import 'package:schoolo_teacher/core/widgets/space_widget.dart';
import 'package:schoolo_teacher/features/contentManagement/data/models/content_attachment_model.dart';
import 'package:schoolo_teacher/features/contentManagement/data/models/content_model.dart';
import 'package:schoolo_teacher/features/contentManagement/presentation/bloc/content_bloc.dart';
import 'package:schoolo_teacher/features/contentManagement/presentation/pages/attechment_manager.dart';
import 'package:schoolo_teacher/features/contentManagement/presentation/pages/image_viewer_page.dart';
import 'package:schoolo_teacher/features/contentManagement/presentation/pages/pdf_viewer_page.dart';
import 'package:schoolo_teacher/features/contentManagement/presentation/pages/video_view_page.dart';

class ContentDetailsModal extends StatelessWidget {
  final ContentModel content;

  const ContentDetailsModal({super.key, required this.content});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: BlocProvider.of<ContentBloc>(context),
      child: DraggableScrollableSheet(
        initialChildSize: 0.7,
        minChildSize: 0.4,
        maxChildSize: 0.9,
        expand: false,
        builder: (context, scrollController) {
          return Scaffold(
            body: SingleChildScrollView(
              controller: scrollController,
              child: Padding(
                padding: EdgeInsets.all(SizeConfig.defualtSize! * 2),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: SizeConfig.defualtSize! * 6,
                        height: SizeConfig.defualtSize! * 0.8,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                    const VerticalSpace(2),
                    Row(
                      children: [
                        Container(
                          width: SizeConfig.defualtSize! * 6,
                          height: SizeConfig.defualtSize! * 6,
                          decoration: BoxDecoration(
                            color: primaryColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Center(
                            child: Icon(
                              _getContentTypeIcon(content),
                              size: SizeConfig.defualtSize! * 3,
                              color: primaryColor,
                            ),
                          ),
                        ),
                        const HorizontalSpace(2),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                content.title,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: SizeConfig.screenWidth! / 18,
                                  color: Colors.black87,
                                ),
                              ),
                              const VerticalSpace(0.5),
                              Text(
                                'Uploaded on ${content.createdAt.toString().substring(0, 10)}',
                                style: TextStyle(
                                  color: Colors.grey[600],
                                  fontSize: SizeConfig.screenWidth! / 28,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const VerticalSpace(2),
                    if (content.description != null &&
                        content.description!.isNotEmpty)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Description',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.grey[700],
                              fontSize: SizeConfig.screenWidth! / 22,
                            ),
                          ),
                          const VerticalSpace(1),
                          Text(
                            content.description!,
                            style: TextStyle(
                              fontSize: SizeConfig.screenWidth! / 26,
                              color: Colors.grey[600],
                            ),
                          ),
                          const VerticalSpace(2),
                        ],
                      ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Attachments',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.grey[700],
                            fontSize: SizeConfig.screenWidth! / 22,
                          ),
                        ),
                        ElevatedButton.icon(
                          icon: Icon(
                            Icons.add,
                            size: SizeConfig.defualtSize! * 1.8,
                          ),
                          label: Text(
                            'Add More',
                            style: TextStyle(
                              fontSize: SizeConfig.screenWidth! / 25,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            padding: EdgeInsets.symmetric(
                              horizontal: SizeConfig.defualtSize! * 1.5,
                              vertical: SizeConfig.defualtSize! * 0.8,
                            ),
                          ),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => AttachmentManager(
                                  contentId: content.id,
                                  contentTitle: content.title,
                                  dioClient: DioClient(),
                                ),
                              ),
                            );
                            context.read<ContentBloc>().add(
                              LoadSectionContentsEvent(
                                sectionId: content.sectionId,
                                classId: content.classId,
                                subjectId: content.subjectId,
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                    const VerticalSpace(2),
                    if (content.attachments.isNotEmpty)
                      GridView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: SizeConfig.defualtSize! * 1.5,
                          mainAxisSpacing: SizeConfig.defualtSize! * 1.5,
                          childAspectRatio: 0.8,
                        ),
                        itemCount: content.attachments.length,
                        itemBuilder: (context, index) => _buildAttachmentItem(
                          content.attachments[index],
                          context,
                        ),
                      )
                    else
                      Container(
                        padding: EdgeInsets.all(SizeConfig.defualtSize! * 10),
                        child: Center(
                          child: Text(
                            'No attachments yet',
                            style: TextStyle(
                              color: primaryColor,
                              fontSize: SizeConfig.screenWidth! / 25,
                            ),
                          ),
                        ),
                      ),
                    const VerticalSpace(3),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildAttachmentItem(
    AttachmentModel attachment,
    BuildContext context,
  ) {
    final fileName = attachment.file.split('/').last;
    final ext = fileName.split('.').last.toLowerCase();

    return InkWell(
      onTap: () => _previewAttachment(attachment, context),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            height: SizeConfig.defualtSize! * 8,
            decoration: BoxDecoration(
              color: _getAttachmentColor(ext),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Icon(
                _getAttachmentIcon(ext),
                size: SizeConfig.defualtSize! * 4,
                color: Colors.white,
              ),
            ),
          ),
          const VerticalSpace(0.5),
          Text(
            fileName,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: SizeConfig.screenWidth! / 30),
          ),
        ],
      ),
    );
  }

  IconData _getContentTypeIcon(ContentModel content) {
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

  IconData _getAttachmentIcon(String ext) {
    if (['jpg', 'jpeg', 'png'].contains(ext)) return Icons.image;
    if (['mp4', 'mov'].contains(ext)) return Icons.videocam;
    if (ext == 'pdf') return Icons.picture_as_pdf;
    if (['doc', 'docx'].contains(ext)) return Icons.description;
    return Icons.insert_drive_file;
  }

  Color _getAttachmentColor(String ext) {
    if (['jpg', 'jpeg', 'png'].contains(ext)) return Colors.blue;
    if (['mp4', 'mov'].contains(ext)) return Colors.purple;
    if (ext == 'pdf') return Colors.red;
    if (['doc', 'docx'].contains(ext)) return Colors.blue[800]!;
    return Colors.grey;
  }
void _previewAttachment(AttachmentModel attachment, BuildContext context) {
  final file = attachment.file.toLowerCase();
  final ext = file.split('.').last.toLowerCase();

  if (['jpg', 'jpeg', 'png'].contains(ext)) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ImageViewerPage(imageUrl: attachment.file),
      ),
    );
  } else if (['mp4', 'mov'].contains(ext)) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => VideoViewerPage(videoUrl: attachment.file),
      ),
    );
  } else if (ext == 'pdf') {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SfPdfViewerPage(fileUrl: attachment.file),
      ),
    );
  } else {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Preview not available for this file type')),
    );
  }
}



}