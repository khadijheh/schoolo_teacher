import 'package:flutter/material.dart';
import '../../../../core/utils/constants.dart';
import '../../../../core/utils/size_config.dart';

class StudentsListHeader extends StatelessWidget {
  final int studentsCount;

  const StudentsListHeader({
    super.key,
    required this.studentsCount,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.defualtSize! * 1.5,
        vertical: SizeConfig.defualtSize!,
      ),
      child: Row(
        children: [
          Text(
            'Students List',
            style: TextStyle(
              fontSize: SizeConfig.defualtSize! * 3,
              fontWeight: FontWeight.bold,
              color: Colors.grey.shade800,
            ),
          ),
          const Spacer(),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: SizeConfig.defualtSize! * 1.8,
              vertical: SizeConfig.defualtSize! * 0.5,
            ),
            decoration: BoxDecoration(
              color: primaryColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              'Total: $studentsCount',
              style: TextStyle(
                color: whiteColor,
                fontWeight: FontWeight.bold,
                fontSize: SizeConfig.defualtSize! * 1.8,
              ),
            ),
          ),
        ],
      ),
    );
  }
}