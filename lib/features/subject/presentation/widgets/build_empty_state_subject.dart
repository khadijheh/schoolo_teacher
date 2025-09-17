import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:schoolo_teacher/core/utils/constants.dart';
import 'package:schoolo_teacher/core/utils/size_config.dart';
import 'package:schoolo_teacher/core/widgets/space_widget.dart';

class BuildEmptyStateSubject extends StatelessWidget {
  const BuildEmptyStateSubject({super.key});

  @override
  Widget build(BuildContext context) {
  return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: SizeConfig.screenHeight!*0.3,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              // ignore: deprecated_member_use
              color: primaryColor.withOpacity(0.1),
            ),
            padding: EdgeInsets.all(SizeConfig.screenWidth! / 5),
            child: Icon(
              Icons.school,
              size: SizeConfig.defualtSize! *15,
              color: primaryColor,
            ),
          ),
          const VerticalSpace(3),
          Text(
            'subjects.no_subjects'.tr(),
            style: TextStyle(
              fontSize: SizeConfig.screenWidth! / 15,
              color: blockColor,
              fontWeight: FontWeight.w600,
            ),
          ),
          const VerticalSpace(1),
          Text(
            "Oops!!!!",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: SizeConfig.screenWidth! / 25,
              // ignore: deprecated_member_use
              color: blockColor.withOpacity(0.6),
            ),
          ),
          const VerticalSpace(3),
         ],
      ),
    );
   }
}