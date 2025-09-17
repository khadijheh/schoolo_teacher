import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:schoolo_teacher/core/utils/constants.dart';
import 'package:schoolo_teacher/core/utils/size_config.dart';
import 'package:schoolo_teacher/core/widgets/space_widget.dart';

class ContentLoadingState extends StatelessWidget {
  const ContentLoadingState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: SizeConfig.screenWidth! / 7,
            height: SizeConfig.screenHeight! / 14,
            child: CircularProgressIndicator(
              strokeWidth: 3,
              color: primaryColor,
            ),
          )
              .animate(onPlay: (controller) => controller.repeat())
              .rotate(duration: 1000.ms),
          const VerticalSpace(2),
          Text(
            'content.loading'.tr(),
            style: TextStyle(
              color: primaryColor,
              fontSize: SizeConfig.screenWidth! / 20,
              fontWeight: FontWeight.w600,
            ),
          ).animate().fadeIn(delay: 200.ms),
        ],
      ),
    );
  }
}