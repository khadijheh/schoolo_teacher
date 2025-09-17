import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:schoolo_teacher/core/utils/constants.dart';
import 'package:schoolo_teacher/core/utils/size_config.dart';
import 'package:schoolo_teacher/core/widgets/space_widget.dart';

class BuildInteractiveInfoTile extends StatelessWidget {
  final BuildContext context;
  final IconData icon;
final  String titleKey;
final  String value;
 final Color color;
 final bool showCopyButton ;

  const BuildInteractiveInfoTile(  {super.key, required this.context, required this.icon, required this.titleKey, required this.value, required this.color,  required this. showCopyButton,});

  @override
  Widget build(BuildContext context) {
  return InkWell(
    borderRadius: BorderRadius.circular(20),
    child: Padding(
      padding: EdgeInsets.symmetric(vertical: SizeConfig.defualtSize! * 0.5),
      child: Row(
        children: [
          Container(
            width: SizeConfig.defualtSize! * 4,
            height: SizeConfig.defualtSize! * 4,
            decoration: BoxDecoration(
              // ignore: deprecated_member_use
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  // ignore: deprecated_member_use
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 5,
                  spreadRadius: 1,
                ),
              ],
            ),
            child: Icon(icon, color: color, size: SizeConfig.defualtSize! * 2),
          ),
          const HorizontalSpace(1),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titleKey,
                  style: TextStyle(
                    fontSize: SizeConfig.defualtSize! * 2,
                    color: primaryColor,
                  ),
                ),
                const VerticalSpace(0.2),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: SizeConfig.defualtSize! * 1.3,
                    fontWeight: FontWeight.w500,
                    color: blockColor,
                  ),
                ),
              ],
            ),
          ),
          if (showCopyButton)
            Container(
              decoration: BoxDecoration(
                color: Colors.grey[100],
                shape: BoxShape.circle,
              ),
              child: IconButton(
                icon: Icon(
                  Icons.content_copy,
                  size: SizeConfig.defualtSize! * 2,
                  color: Colors.grey[700],
                ),
                onPressed: () => copyToClipboard(value, context),
              ),
            ),
        ],
      ),
    ),
  );
  }
}

void copyToClipboard(String text, BuildContext context) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text('profile.copied'.tr()),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ),
  );
}
