
import 'dart:io';
import 'package:easy_localization/easy_localization.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:schoolo_teacher/core/utils/constants.dart';
import 'package:schoolo_teacher/core/utils/size_config.dart';
import 'package:schoolo_teacher/core/widgets/space_widget.dart';
import 'package:schoolo_teacher/features/contentManagement/data/models/content_model.dart';
import 'package:schoolo_teacher/features/contentManagement/presentation/bloc/content_bloc.dart';
import 'package:schoolo_teacher/features/contentManagement/presentation/pages/image_viewer_page.dart';
import 'package:schoolo_teacher/features/contentManagement/presentation/pages/video_view_page.dart';
import 'package:schoolo_teacher/features/contentManagement/presentation/widgets/content_form_fields.dart';
import 'package:schoolo_teacher/features/contentManagement/presentation/widgets/content_form_header.dart';
import 'package:schoolo_teacher/features/contentManagement/presentation/widgets/media_selection_buttons.dart';
import 'package:schoolo_teacher/features/contentManagement/presentation/widgets/selected_files_list.dart';
import 'package:schoolo_teacher/features/subject/data/models/section_model.dart';

class AddContentForm extends StatefulWidget {
  final Function(ContentModel) onContentAdded;
  final List<File>? initialFiles;
  final ContentModel? initialContent;
  final int sectionId;
  final SectionModel section;
  final int subjectId;

  const AddContentForm({
    super.key,
    required this.onContentAdded,
    this.initialFiles,
    this.initialContent,
    required this.section,
    required this.subjectId,
    required this.sectionId,
  });

  @override
  State<AddContentForm> createState() => _AddContentFormState();
}

class _AddContentFormState extends State<AddContentForm> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  List<File> _selectedFiles = [];
  bool _isUploading = false;

  @override
  void initState() {
    super.initState();
    if (widget.initialContent != null) {
      _titleController.text = widget.initialContent!.title;
      _descController.text = widget.initialContent!.description ?? '';
    }
    _selectedFiles = widget.initialFiles ?? [];
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isUploading = true);

    try {
      if (widget.initialContent == null) {
        context.read<ContentBloc>().add(
          AddContentEvent(
            subjectId: widget.subjectId,
            sectionId: widget.sectionId,
            classId: widget.section.classId,
            title: _titleController.text,
            description: _descController.text.isNotEmpty
                ? _descController.text
                : null,
            files: _selectedFiles,
          ),
        );
      } else {
        context.read<ContentBloc>().add(
          UpdateContentEvent(
            contentId: widget.initialContent!.id,
            sectionId: widget.sectionId,
            classId: widget.section.classId,
            subjectId: widget.subjectId,
            title: _titleController.text,
            description: _descController.text.isNotEmpty
                ? _descController.text
                : null,
            newFiles: _selectedFiles,
          ),
        );
      }

      if (!mounted) return;
      Navigator.pop(context);
    } catch (e) {
      _showError('error.general'.tr(args: [e.toString()]));
    } finally {
      if (mounted) {
        setState(() => _isUploading = false);
      }
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ContentBloc, ContentState>(
      listener: (context, state) {
        if (state is ContentError) {
          _showError(state.message);
        } else if (state is ContentOperationSuccess) {
          widget.onContentAdded(ContentModel.fromEntity(state.content));
        } else if (state is ContentUpdatedSuccess) {
          widget.onContentAdded(ContentModel.fromEntity(state.content));
        }
      },
      child: SingleChildScrollView(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Container(
          padding: EdgeInsets.all(SizeConfig.defualtSize! * 3),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 20,
                spreadRadius: 5,
              ),
            ],
          ),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ContentFormHeader(
                  isEditing: widget.initialContent != null,
                  onClose: () => Navigator.pop(context),
                ),
                const VerticalSpace(2),
                ContentFormFields(
                  titleController: _titleController,
                  descController: _descController,
                ),
                const VerticalSpace(2),
                MediaSelectionButtons(
                  onPickFromGallery: _pickFromGallery,
                  onPickVideos: _pickVideos,
                  onPickFiles: _pickFiles,
                ),
                const VerticalSpace(2),
                if (_selectedFiles.isNotEmpty)
                  SelectedFilesList(
                    files: _selectedFiles,
                    onRemoveFile: _removeFile,
                    onPreviewMedia: _previewMedia,
                  ),
                const VerticalSpace(3),
                _buildSubmitButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSubmitButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          padding: EdgeInsets.symmetric(
            vertical: SizeConfig.defualtSize! * 1.8,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 0,
        ),
        onPressed: _isUploading ? null : _submitForm,
        child: _isUploading
            ? SizedBox(
                width: SizeConfig.defualtSize! * 2.5,
                height: SizeConfig.defualtSize! * 2.5,
                child: CircularProgressIndicator(
                  strokeWidth: 3,
                  color: Colors.white,
                ),
              )
            : Text(
                'content.save'.tr(),
                style: TextStyle(
                  color: Colors.white,
                  fontSize: SizeConfig.screenWidth! / 24,
                  fontWeight: FontWeight.w600,
                ),
              ),
      ),
    );
  }

  Future<void> _pickFromGallery() async {
    try {
      final pickedFile = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
      );

      if (pickedFile != null) {
        debugPrint('Starting image pick from gallery');
        setState(() => _selectedFiles.add(File(pickedFile.path)));
        debugPrint('Picked image: ${pickedFile.path}');
      }
    } catch (e) {
      debugPrint('Error picking image: $e');

      _showError('error.image_select'.tr(args: [e.toString()]));
    }
  }

  Future<void> _pickVideos() async {
    try {
      final pickedFile = await ImagePicker().pickVideo(
        source: ImageSource.gallery,
      );

      if (pickedFile != null) {
        setState(() => _selectedFiles.add(File(pickedFile.path)));
      }
    } catch (e) {
      _showError('error.video_select'.tr(args: [e.toString()]));
    }
  }
Future<void> _pickFiles() async {
  try {
    final result = await FilePicker.platform.pickFiles(
      allowMultiple: true, 
      type: FileType.custom,
      allowedExtensions: ['jpg', 'jpeg', 'png', 'pdf', 'mp4', 'mov', 'doc', 'docx'],
    );

    if (result != null) {
      setState(() {
        _selectedFiles.addAll(result.paths.map((path) => File(path!)).toList());
      });
      debugPrint('Selected ${result.files.length} files');
    }
  } catch (e) {
    debugPrint('Error picking files: $e');
    _showError('error.file_select'.tr(args: [e.toString()]));
  }
}
  void _removeFile(File file) {
    setState(() => _selectedFiles.remove(file));
  }

  void _previewMedia(File file) {
    final ext = file.path.split('.').last.toLowerCase();
    if (['jpg', 'jpeg', 'png'].contains(ext)) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => ImageViewerPage(imageUrl: file.path)),
      );
    } else if (['mp4', 'mov'].contains(ext)) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) =>
          VideoViewerPage(videoUrl:file.path  ), 
          // VideoViewerPage(videoFile: File(file.path)),
        ),
      );
    }
  }
}
