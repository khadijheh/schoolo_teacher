import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:schoolo_teacher/core/utils/constants.dart';
import 'package:schoolo_teacher/core/utils/size_config.dart';
import 'package:schoolo_teacher/core/widgets/space_widget.dart';

class ExamsEmptyState extends StatelessWidget {
  final bool isFiltered;

  const ExamsEmptyState({super.key, this.isFiltered = false});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            isFiltered ? Icons.filter_alt_off : Icons.assignment,
            size: SizeConfig.defualtSize! * 8,
            // ignore: deprecated_member_use
            color: primaryColor.withOpacity(0.5),
          ),
          VerticalSpace(1),
          Text(
            'no exams found'.tr(),
            style: TextStyle(
              fontSize: SizeConfig.defualtSize! * 2.2,
              fontWeight: FontWeight.bold,
              // ignore: deprecated_member_use
              color: primaryColor.withOpacity(0.5),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ).animate().scale(),
    );
  }
}
