import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:schoolo_teacher/core/utils/constants.dart';
import 'package:schoolo_teacher/core/utils/size_config.dart';

class ContentFormHeader extends StatelessWidget {
  final bool isEditing;
  final VoidCallback onClose;

  const ContentFormHeader({
    super.key,
    required this.isEditing,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          icon: Icon(Icons.close_rounded, color: Colors.grey[600]),
          onPressed: onClose,
        ),
        Text(
          isEditing ? 'content.edit'.tr() : 'content.add_new'.tr(),
          style: TextStyle(
            color: primaryColor,
            fontSize: SizeConfig.screenWidth! / 20,
            fontWeight: FontWeight.w600,
          ),
        ),
     
      ],
    );
  }
}