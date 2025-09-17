import 'package:flutter/material.dart';
import 'package:schoolo_teacher/core/utils/constants.dart';
import 'package:schoolo_teacher/core/utils/size_config.dart';
import 'package:schoolo_teacher/core/widgets/space_widget.dart';

class DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color? iconColor;
  final Color? labelColor;
  final Color? valueColor;
  final double? iconSize;
  final double? labelFontSize;
  final double? valueFontSize;
  final double? verticalSpacing;

  const DetailRow({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    this.iconColor,
    this.labelColor,
    this.valueColor,
    this.iconSize,
    this.labelFontSize,
    this.valueFontSize,
    this.verticalSpacing = 0.5,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          size:  SizeConfig.screenWidth!/20,
          color:  primaryColor.withOpacity(0.7),
        ),
        HorizontalSpace(1.5),
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize:  SizeConfig.screenWidth!/20,
                  color: primaryColor
                ),
              ),
              HorizontalSpace( 0.5),
              Text(
                value,
                style: TextStyle(
                  fontSize: SizeConfig.screenWidth! /25,
                  fontWeight: FontWeight.w500,
                  color: valueColor ?? const Color(0xff333333),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}