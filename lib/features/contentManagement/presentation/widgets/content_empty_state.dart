import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:schoolo_teacher/core/utils/constants.dart';
import 'package:schoolo_teacher/core/utils/size_config.dart';
import 'package:schoolo_teacher/core/widgets/space_widget.dart';

class ContentEmptyState extends StatelessWidget {
  const ContentEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.folder_open_rounded,
            size: SizeConfig.defualtSize! * 15,
            color: primaryColor.withOpacity(0.3),
          ).animate().shake(delay: 300.ms),
          const VerticalSpace(2),
          Text(
            'content.empty_title'.tr(),
            style: TextStyle(
              fontSize: SizeConfig.screenWidth! / 20,
              color: primaryColor.withOpacity(0.8),
              fontWeight: FontWeight.w600,
            ),
          ).animate().fadeIn(delay: 400.ms),
          const VerticalSpace(1),
          Text(
            'content.empty_subtitle'.tr(),
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: SizeConfig.screenWidth! / 26,
            ),
            textAlign: TextAlign.center,
          ).animate().fadeIn(delay: 500.ms),
        ],
      ),
    );
  }
}