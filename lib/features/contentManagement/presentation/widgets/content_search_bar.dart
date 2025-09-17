import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:schoolo_teacher/core/utils/constants.dart';
import 'package:schoolo_teacher/core/utils/size_config.dart';

class ContentSearchBar extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onClear;

  const ContentSearchBar({
    super.key,
    required this.controller,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(SizeConfig.defualtSize! * 2),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          filled: true,
          // ignore: deprecated_member_use
          fillColor: primaryColor.withOpacity(0.3),
          hintText: 'content.search_hint'.tr(),
          prefixIcon: Icon(Icons.search_rounded, color: Colors.grey[500]),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          contentPadding: EdgeInsets.symmetric(
            vertical: SizeConfig.defualtSize! * 1.5,
            horizontal: SizeConfig.screenWidth! / 20,
          ),
          suffixIcon: controller.text.isNotEmpty
              ? IconButton(
                  icon: Icon(Icons.clear_rounded, color: Colors.grey[500]),
                  onPressed: onClear,
                )
              : null,
        ),
      ),
    );
  }
}