import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:file_picker/file_picker.dart';
import 'package:schoolo_teacher/core/network/dio_client.dart';
import 'package:schoolo_teacher/core/utils/constants.dart';
import 'package:schoolo_teacher/features/contentManagement/data/datasource/attachment_remote_data_source.dart';
import 'package:schoolo_teacher/features/contentManagement/data/repo/attachment_repository_impl.dart';
import 'package:schoolo_teacher/features/contentManagement/domain/usecases/attachment_usecases.dart';
import 'package:schoolo_teacher/features/contentManagement/presentation/bloc/attachment_bloc.dart';
import 'package:schoolo_teacher/features/contentManagement/presentation/bloc/attachment_event.dart';
import 'package:schoolo_teacher/features/contentManagement/domain/entities/attachment_entity.dart';
import 'package:schoolo_teacher/features/contentManagement/presentation/bloc/attachment_state.dart';
import 'package:schoolo_teacher/features/contentManagement/presentation/pages/image_viewer_page.dart';
import 'package:schoolo_teacher/features/contentManagement/presentation/pages/pdf_viewer_page.dart';
import 'package:schoolo_teacher/features/contentManagement/presentation/pages/video_view_page.dart';

class AttachmentManager extends StatelessWidget {
  final int contentId;
  final String contentTitle;
  final DioClient dioClient;

  const AttachmentManager({
    super.key,
    required this.contentId,
    required this.contentTitle,
    required this.dioClient,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => _createAttachmentBloc(),
      child: Scaffold(
        appBar: AppBar(
          title: Text('Manage Attachments - $contentTitle'),
          actions: [
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: () => context.read<AttachmentBloc>().add(
                LoadAttachmentsEvent(contentId: contentId),
              ),
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              _buildAddButton(context),
              const SizedBox(height: 16),
              Expanded(child: _buildAttachmentsList()),
            ],
          ),
        ),
      ),
    );
  }

  AttachmentBloc _createAttachmentBloc() {
    return AttachmentBloc(
      getAttachments: GetContentAttachments(
        AttachmentRepositoryImpl(
          remoteDataSource: AttachmentRemoteDataSourceImpl(
            dioClient: dioClient,

          ),
        ),
      ),
      addAttachment: AddAttachment(
        AttachmentRepositoryImpl(
          remoteDataSource: AttachmentRemoteDataSourceImpl(
            dioClient: dioClient,

          ),
        ),
      ),
      deleteAttachment: DeleteAttachment(
        AttachmentRepositoryImpl(
          remoteDataSource: AttachmentRemoteDataSourceImpl(
            dioClient: dioClient,
          ),
        ),
      ),
    )..add(LoadAttachmentsEvent(contentId: contentId));
  }

  Widget _buildAddButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        icon: const Icon(Icons.add),
        label: const Text('Add Attachment'),
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          padding: const EdgeInsets.symmetric(vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onPressed: () => _showFilePicker(context),
      ),
    );
  }

  Future<void> _showFilePicker(BuildContext context) async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowMultiple: true, // السماح باختيار عدة ملفات
        allowedExtensions: ['jpg', 'png', 'pdf', 'mp4', 'doc', 'docx'],
      );

      if (result != null && result.files.isNotEmpty) {
        for (final file in result.files) {
          if (file.path != null) {
            await _uploadFile(context, File(file.path!));
          }
        }
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error selecting file: ${e.toString()}')),
      );
    }
  }
  Future<void> _uploadFile(BuildContext context, File file) async {
  final bloc = context.read<AttachmentBloc>();
  final fileName = file.path.split('/').last;

  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) => AlertDialog(
      title: const Text('Uploading File'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircularProgressIndicator(),
          const SizedBox(height: 16),
          Text('Uploading: $fileName'),
        ],
      ),
    ),
  );

  try {

     bloc.add(
      AddAttachmentEvent(
      contentId: contentId,
      file: file,
      description: fileName,
    ));
    await bloc.stream.firstWhere((state) => 
      state is AttachmentOperationSuccess || state is AttachmentError);
    
    // ignore: use_build_context_synchronously
    Navigator.of(context).pop(); // أغلق dialog التحميل
    
    if (bloc.state is AttachmentOperationSuccess) {
      Navigator.of(context).pop(); // أغلق واجهة الإدارة
    }
  } catch (e) {
 Navigator.pop(context);
     ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Error: ${e.toString()}')),
    );
  }finally{
     Navigator.pop(context);
  }
}

  Widget _buildAttachmentsList() {
   return BlocListener<AttachmentBloc, AttachmentState>(
    listenWhen: (previous, current) => current is AttachmentOperationSuccess,
    listener: (context, state) {
      if (state is AttachmentOperationSuccess) {
        context.read<AttachmentBloc>().add(LoadAttachmentsEvent(contentId: contentId));
      }
    },
    child: BlocConsumer<AttachmentBloc, AttachmentState>(
      listener: (context, state) {
         if (state is AttachmentOperationSuccess || 
      state is AttachmentError || 
      state is AttachmentDeletedSuccess ||
      state is AttachmentOperationInProgress) { 
    Navigator.of(context).pop(); 
  }
        if (state is AttachmentError) {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }
        if (state is AttachmentOperationSuccess || 
            state is AttachmentDeletedSuccess) {
          Navigator.pop(context);
          if (state is AttachmentOperationSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Attachment uploaded successfully')),
            );
          }
        }
      },
      builder: (context, state) {
        
        if (state is AttachmentLoading ) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is AttachmentLoaded) {
          return state.attachments.isEmpty
              ? _buildEmptyState()
              : GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.8,
                  ),
                  itemCount: state.attachments.length,
                  itemBuilder: (context, index) => 
                      _buildAttachmentCard(state.attachments[index], context),
                );
        } else if (state is AttachmentError) {
          return Center(child: Text(state.message));
        } else {
          return const Center(child: Text('An error occurred'));
        }
      },
   ));
  }

  Widget _buildAttachmentCard(AttachmentEntity attachment, BuildContext context) {
    final fileName = attachment.fileUrl.split('/').last;
    final ext = fileName.split('.').last.toLowerCase();

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => _previewAttachment(attachment, context),
        child: Column(
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: _getAttachmentColor(ext).withOpacity(0.1),
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                ),
                child: Center(
                  child: Icon(
                    _getAttachmentIcon(ext),
                    size: 48,
                    color: _getAttachmentColor(ext),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    fileName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        ext.toUpperCase(),
                        style: const TextStyle(color: Colors.grey),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => _confirmDelete(attachment, context),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.attach_file, size: 64, color: Colors.grey[400]),
          const SizedBox(height: 16),
          const Text('No attachments yet'),
          const SizedBox(height: 8),
          Text(
            'Click the button above to add attachments',
            style: TextStyle(color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }

  IconData _getAttachmentIcon(String ext) {
    if (['jpg', 'jpeg', 'png'].contains(ext)) return Icons.image;
    if (['mp4', 'mov'].contains(ext)) return Icons.videocam;
    if (ext == 'pdf') return Icons.picture_as_pdf;
    if (['doc', 'docx'].contains(ext)) return Icons.description;
    return Icons.insert_drive_file;
  }

  // Color _getAttachmentColor(String ext) {
  //   if (['jpg', 'jpeg', 'png'].contains(ext)) return Colors.blue;
  //   if (['mp4', 'mov'].contains(ext)) return Colors.purple;
  //   if (ext == 'pdf') return Colors.red;
  //   if (['doc', 'docx'].contains(ext)) return Colors.blue[800]!;
  //   return Colors.grey;
  // }
Color _getAttachmentColor(String ext) {
  const Color imageColor = Color(0xFF42A5F5); // أزرق فاتح
  const Color videoColor = Color(0xFFAB47BC); // بنفسجي
  const Color pdfColor = Color(0xFFEF5350);   // أحمر
  const Color docColor = Color(0xFF1E88E5);  // أزرق غامق
  const Color defaultColor = Color(0xFF78909C); // رمادي

  if (['jpg', 'jpeg', 'png'].contains(ext)) return imageColor;
  if (['mp4', 'mov'].contains(ext)) return videoColor;
  if (ext == 'pdf') return pdfColor;
  if (['doc', 'docx'].contains(ext)) return docColor;
  return defaultColor;
}

void _previewAttachment(AttachmentEntity attachment, BuildContext context) {
  final file = attachment.fileUrl.toLowerCase();
  final ext = file.split('.').last.toLowerCase();

  if (['jpg', 'jpeg', 'png'].contains(ext)) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ImageViewerPage(imageUrl: attachment.fileUrl),
      ),
    );
  } else if (['mp4', 'mov'].contains(ext)) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => VideoViewerPage(videoUrl: attachment.fileUrl),
      ),
    );
  } else if (ext == 'pdf') {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SfPdfViewerPage(fileUrl: attachment.fileUrl),
      ),
    );
  } else {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Preview not available for this file type')),
    );
  }
}
  // void _previewAttachment(AttachmentEntity attachment, BuildContext context) {
  //   final file = attachment.fileUrl.toLowerCase();
  //   final ext = file.split('.').last.toLowerCase();

  //   if (['mp4', 'mov'].contains(ext)) {
  //     Navigator.push(
  //       context,
  //       MaterialPageRoute(
  //         builder: (_) => 
  //         VideoViewerPage(videoUrl:  attachment.fileUrl),
  //         // VideoViewerPage(videoFile: File(attachment.fileUrl)),
  //       ),
  //     );
  //   } else {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(content: Text('Preview not available for this file type')),
  //     );
  //   }
  // }

  void _confirmDelete(AttachmentEntity attachment, BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Attachment'),
        content: const Text('Are you sure you want to delete this attachment?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              context.read<AttachmentBloc>().add(
                DeleteAttachmentEvent(
                  attachmentId: attachment.id,
                  contentId: contentId,
                ),
              );
            },
            child: const Text(
              'Delete',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}