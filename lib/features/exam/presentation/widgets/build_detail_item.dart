import 'package:flutter/material.dart';
import 'package:schoolo_teacher/core/utils/constants.dart';
import 'package:schoolo_teacher/core/utils/size_config.dart';

class BuildDetailItem extends StatelessWidget {
  final IconData icon;
final  String text;
  const BuildDetailItem({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
 return Row(
      children: [
        Icon(icon, size: SizeConfig.defualtSize! * 3, color: primaryColor),
        SizedBox(width: 5),
        Text(
          text,
          style: TextStyle(
            fontSize: SizeConfig.defualtSize! * 2,
            color: Colors.grey.shade700,
          ),
        ),
      ],
    );
   }
}