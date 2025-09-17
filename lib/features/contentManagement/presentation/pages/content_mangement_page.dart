import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:schoolo_teacher/core/utils/constants.dart';
import 'package:schoolo_teacher/core/utils/size_config.dart';
import 'package:schoolo_teacher/core/widgets/custom_app_bar.dart';
import 'package:schoolo_teacher/features/contentManagement/data/models/content_model.dart';
import 'package:schoolo_teacher/features/contentManagement/presentation/bloc/content_bloc.dart';
import 'package:schoolo_teacher/features/contentManagement/presentation/pages/add_content_form.dart';
import 'package:schoolo_teacher/features/contentManagement/presentation/pages/content_detail_model.dart';
import 'package:schoolo_teacher/features/contentManagement/presentation/widgets/content_card.dart';
import 'package:schoolo_teacher/features/contentManagement/presentation/widgets/content_empty_state.dart';
import 'package:schoolo_teacher/features/contentManagement/presentation/widgets/content_loading_state.dart';
import 'package:schoolo_teacher/features/contentManagement/presentation/widgets/content_search_bar.dart';
import 'package:schoolo_teacher/features/subject/data/models/section_model.dart';
import 'package:schoolo_teacher/injection_containe.dart';

class ContentManagementPage extends StatelessWidget {
  final SectionModel section;
  final int subjectId;
  final int sectionId;

  const ContentManagementPage({
    super.key,
    required this.section,
    required this.subjectId,
    required this.sectionId,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<ContentBloc>(),
      child: _ContentManagementPageContent(
        sectionId: sectionId,
        section: section,
        subjectId: subjectId,
      ),
    );
  }
}

// ignore: must_be_immutable
class _ContentManagementPageContent extends StatefulWidget {
  final SectionModel section;
  final int subjectId;
  final int sectionId;

  _ContentManagementPageContent({
    required this.section,
    required this.subjectId,
    required this.sectionId,
  });

  @override
  State<_ContentManagementPageContent> createState() =>
      _ContentManagementPageState();
}

class _ContentManagementPageState extends State<_ContentManagementPageContent> {
  late final TextEditingController _searchController;
  List<ContentModel> _contents = [];
  List<ContentModel> _filteredContents = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _loadContents();
    _searchController.addListener(_filterContents);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadContents() async {
    debugPrint('Loading contents for section: ${widget.sectionId}');
debugPrint('SectionID: ${widget.sectionId}, ClassID: ${widget.section.classId}, SubjectID: ${widget.subjectId}');
    setState(() => _isLoading = true);
    context.read<ContentBloc>().add(
      LoadSectionContentsEvent(
        sectionId: widget.sectionId,
        classId: widget.section.classId,
        subjectId: widget.subjectId,
      ),
    );
  }

  void _filterContents() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredContents = _contents.where((content) {
        return content.title.toLowerCase().contains(query);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ContentBloc, ContentState>(
      listener: (context, state) {
        if (state is ContentLoaded) {
          setState(() {
            _contents = state.contents
                .map((e) => ContentModel.fromEntity(e))
                .toList();
            _filteredContents = _contents;
            _isLoading = false;
          });
        } else if (state is ContentError) {
          setState(() => _isLoading = false);
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        } else if (state is ContentDeletedSuccess) {
          setState(() {
            _contents.removeWhere((content) => content.id == state.contentId);
            _filterContents();
          });
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('content.delete_success'.tr()),
              backgroundColor: Colors.green,
            ),
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
         
          appBar: CustomAppBar(
            title: '${widget.section.name} - ${'content.title'.tr()}',
            actions: [
              IconButton(
                icon: Icon(Icons.refresh, color: primaryColor),
                onPressed: _loadContents,
              ),
            ],
          ),
          body: Column(
            children: [
              ContentSearchBar(
                controller: _searchController,
                onClear: () {
                  _searchController.clear();
                  _filterContents();
                },
              ),
              Expanded(
                child: _isLoading
                    ? const ContentLoadingState()
                    : _filteredContents.isEmpty
                    ? const ContentEmptyState()
                    : _buildContentGrid(),
              ),
            ],
          ).animate().fadeIn(duration: 300.ms),
          floatingActionButton: FloatingActionButton(
            tooltip: "content.add_tooltip".tr(),
            backgroundColor: primaryColor,
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            onPressed: _showAddContentDialog,
            child: Icon(
              Icons.add_rounded,
              color: Colors.white,
              size: SizeConfig.defualtSize! * 4,
            ),
          ).animate().scale(delay: 200.ms),
        );
      },
    );
  }

  Widget _buildContentGrid() {
    return GridView.builder(
      padding: EdgeInsets.all(SizeConfig.defualtSize! * 2),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: SizeConfig.defualtSize! * 2,
        mainAxisSpacing: SizeConfig.defualtSize! * 2,
        childAspectRatio: 0.8,
      ),
      itemCount: _filteredContents.length,
      itemBuilder: (context, index) => ContentCard(
        content: _filteredContents[index],
        onTap: () => _showContentDetails(_filteredContents[index]),
        onEdit: () => _editContent(_filteredContents[index]),
        onDelete: () => _deleteContent(_filteredContents[index]),
        index: index,
      ),
    );
  }

  // استبدال طريقة عرض الـ BottomSheet
  void _showContentDetails(ContentModel content) {
    final contentBloc = context.read<ContentBloc>();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => BlocProvider.value(
        value: contentBloc,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 20,
                spreadRadius: 5,
              ),
            ],
          ),
          child: ContentDetailsModal(content: content),
        ),
      ),
    );
  }
  void _showAddContentDialog() {
    final contentBloc = context.read<ContentBloc>();
debugPrint('SectionID: ${widget.sectionId}, ClassID: ${widget.section.classId}, SubjectID: ${widget.subjectId}');
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => BlocProvider.value(
        value: contentBloc,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 20,
                spreadRadius: 5,
              ),
            ],
          ),
          child: AddContentForm(
            sectionId: widget.sectionId,
            section: widget.section,
            onContentAdded: (content) {
              setState(() {
                _contents.add(content);
                _filterContents();
              });
              Navigator.pop(context);
            },
            subjectId: widget.subjectId,
          ),
        ),
      ),
    );
  }

  void _editContent(ContentModel content) {
    final contentBloc = context
        .read<ContentBloc>(); // احصل على الـ Bloc من السياق الأصلي

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => BlocProvider.value(
        // استخدم BlocProvider.value لمشاركة الـ Bloc
        value: contentBloc,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 20,
                spreadRadius: 5,
              ),
            ],
          ),
          child: AddContentForm(
            sectionId: widget.sectionId,
            section: widget.section,
            initialContent: content,
            onContentAdded: (updatedContent) {
              setState(() {
                int index = _contents.indexOf(content);
                _contents[index] = updatedContent;
                _filterContents();
              });
              Navigator.pop(context);
            },
            subjectId: widget.subjectId,
          ),
        ),
      ),
    );
  }

  void _deleteContent(ContentModel content) {
    final contentBloc = context.read<ContentBloc>();

    showDialog(
      context: context,
      builder: (context) => BlocProvider.value(
        value: contentBloc,
        child: BlocListener<ContentBloc, ContentState>(
          listener: (context, state) {
            if (state is ContentDeletedSuccess) {
              Navigator.pop(context); // إغلاق الحوار
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Content deleted successfully'.tr())),
              );
            }
            if (state is ContentError) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.message)));
            }
          },
          child: AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            title: Text('Delete Content'.tr()),
            content: Text('Are you sure you want to delete this content?'.tr()),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text('Cancel'.tr()),
              ),
              TextButton(
                onPressed: () {
                  contentBloc.add(
                    DeleteContentEvent(
                      contentId: content.id,
                      sectionId: content.sectionId,
                      classId: content.classId,
                      subjectId: content.subjectId,
                    ),
                  );
                },
                child: Text('Delete'.tr(), style: TextStyle(color: Colors.red)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
