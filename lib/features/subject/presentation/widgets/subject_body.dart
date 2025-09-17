import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:schoolo_teacher/core/utils/constants.dart';
import 'package:schoolo_teacher/core/utils/size_config.dart';
import 'package:schoolo_teacher/core/widgets/space_widget.dart';
import 'package:schoolo_teacher/features/subject/data/models/subject_model.dart';
import 'package:schoolo_teacher/features/subject/presentation/bloc/subject_bloc.dart';
import 'package:schoolo_teacher/features/subject/presentation/bloc/subject_event.dart';
import 'package:schoolo_teacher/features/subject/presentation/bloc/subject_state.dart';
import 'package:schoolo_teacher/features/subject/presentation/pages/class_level_page.dart';
import 'package:schoolo_teacher/features/subject/presentation/widgets/build_empty_state_subject.dart';

class SubjectBody extends StatelessWidget {
  SubjectBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SubjectBloc, SubjectState>(
      listener: (context, state) {
        if (state is SubjectError) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      builder: (context, state) {
        if (state is SubjectLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is SubjectLoaded) {
          return _buildMainContent(state.subjects);
        } else if (state is SubjectError) {
          return _buildErrorState(context, state.message);
        } else {
          return BuildEmptyStateSubject();
        }
      },
    );
  }

  Widget _buildMainContent(List<SubjectModel> subjects) {
    return Container(
      color: Colors.transparent,
      padding: EdgeInsets.symmetric(
        vertical: SizeConfig.screenHeight! / 35,
        horizontal: SizeConfig.screenWidth! / 15,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'subjects.my_subjects'.tr(),
            style: TextStyle(
              fontSize: SizeConfig.screenWidth! / 13,
              fontWeight: FontWeight.bold,
              color: primaryColor,
            ),
          ),
          const VerticalSpace(2),
          if (subjects.isEmpty)
            BuildEmptyStateSubject()
          else
            _buildSubjectsGrid(subjects),
        ],
      ),
    );
  }

  Widget _buildSubjectsGrid(List<SubjectModel> subjects) {
    return Expanded(
      child: GridView.builder(
        scrollDirection: Axis.vertical,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: SizeConfig.orientation == Orientation.portrait
              ? 2
              : 3,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.85,
        ),
        itemCount: subjects.length,
        itemBuilder: (context, index) {
          final subject = subjects[index];
          return _buildSubjectCard(
            subject,
            // subject.name,
            // index,
            // description: subject.description,
            // classCount: subject.defaultWeeklyLessons,
            context,
          );
        },
      ),
    );
  }

  Widget _buildSubjectCard(SubjectModel subject, BuildContext context) {
    final colorPair = _gradientPalettes[subject.id % _gradientPalettes.length];
    final iconBgColor =
        _iconBackgroundColors[subject.id % _iconBackgroundColors.length];
    // final subjectKey = _normalizeSubjectKey(subject.name);

    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ClassLevelPage(subject: subject),
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            colors: colorPair,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              // ignore: deprecated_member_use
              color: blockColor.withOpacity(0.4),
              blurRadius: 8,
              spreadRadius: 1,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Stack(
          children: [
            Positioned(
              top: -15,
              right: -15,
              child: Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  // ignore: deprecated_member_use
                  color: Colors.white.withOpacity(0.6),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(SizeConfig.defualtSize! / 0.8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: iconBgColor,
                      ),
                      child: _getSubjectImage(subject.urlIcon),
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        subject.name,
                        style: TextStyle(
                          fontSize: SizeConfig.screenWidth! / 22,
                          fontWeight: FontWeight.w700,
                          color: blockColor,
                          height: 1.2,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const VerticalSpace(0.5),
                      Text(
                        subject.description,
                        style: TextStyle(
                          fontSize: SizeConfig.screenWidth! / 40,
                          // ignore: deprecated_member_use
                          color: blockColor.withOpacity(0.85),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Icon(
                        Icons.class_outlined,
                        size: SizeConfig.screenWidth! / 28,
                        // ignore: deprecated_member_use
                        color: blockColor.withOpacity(0.9),
                      ),
                      const HorizontalSpace(0.5),
                      Text(
                        '${subject.streamType} ',
                        style: TextStyle(
                          fontSize: SizeConfig.screenWidth! / 30,
                          fontWeight: FontWeight.w600,
                          // ignore: deprecated_member_use
                          color: blockColor.withOpacity(0.9),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ).animate().shimmer(delay: Duration(milliseconds: 300)),
    );
  }
final List<List<Color>> _gradientPalettes = [
  [primaryColor, primaryColor.withOpacity(0.7)],
  [secondaryColor, Color(0xFFFFC107)], // تدرج أصفر دافئ
  [Color(0xFF5A7BEF), Color(0xFF8A6BFF)],
  [Color(0xFFFFE53B), Color(0xFFFF7043)],
  [Color(0xFF658AE2), Color(0xFF4FC3F7)],
  [Color(0xFF7CEC9F).withOpacity(0.2), Color(0xFF7CEC9F)],
];

final List<Color> _iconBackgroundColors = [
  primaryColor.withOpacity(0.15),
  secondaryColor.withOpacity(0.15),
  Color(0xFF9D6BFF).withOpacity(0.15),
  Color(0xFFFF7E5F).withOpacity(0.15),
  Color(0xFF5AC8FA).withOpacity(0.15),
  Color(0xFF7CEC9F).withOpacity(0.15),
];

  Image _getSubjectImage(String? imageUrl) {
    print(imageUrl);
    final file = imageUrl!.toLowerCase();
    file.split('.').last.toLowerCase();
    if (imageUrl.isEmpty) {
      return Image.asset(
        'images/physical.png', // صورة افتراضية
        width: SizeConfig.screenWidth! / 10,
        fit: BoxFit.contain,
      );
    }

    return Image.network(
      imageUrl,
      width: SizeConfig.screenWidth! / 10,
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) {
        return Image.asset(
          'images/physical.png', // صورة بديلة في حالة الخطأ
          width: SizeConfig.screenWidth! / 10,
          fit: BoxFit.contain,
        );
      },
    );
  }

  Widget _buildErrorState(BuildContext context, String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 64, color: Colors.red),
          const VerticalSpace(2),
          Text(
            message,
            style: TextStyle(
              fontSize: SizeConfig.screenWidth! / 20,
              color: blockColor,
            ),
            textAlign: TextAlign.center,
          ),
          const VerticalSpace(2),
          ElevatedButton(
            onPressed: () =>
                context.read<SubjectBloc>().add(LoadSubjectsEvent()),
            child: Text('retry'.tr()),
          ),
        ],
      ),
    );
  }
}
