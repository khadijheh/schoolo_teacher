import 'package:flutter/material.dart';
import '../../../subject/data/models/class_model.dart';
import '../../../subject/data/models/section_model.dart';
import '../../../../core/utils/constants.dart';
import '../../../../core/utils/size_config.dart';

class ClassInfoSection extends StatelessWidget {
  final ClassModel classItem;
  final SectionModel section;
  final String subject;

  const ClassInfoSection({
    super.key,
    required this.classItem,
    required this.section,
    required this.subject,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(SizeConfig.defualtSize! * 1.5),
      padding: EdgeInsets.all(SizeConfig.defualtSize! * 1.5),
      decoration: BoxDecoration(
        color: Colors.grey.withOpacity(0.4),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            spreadRadius: 2,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildClassInfoItem(Icons.school, 'Class', classItem.name),
          _buildClassInfoItem(Icons.group, 'Section', section.name),
          _buildClassInfoItem(Icons.menu_book, 'Subject', subject),
        ],
      ),
    );
  }

  Widget _buildClassInfoItem(IconData icon, String title, String value) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(SizeConfig.defualtSize! * 0.5),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: primaryColor.withOpacity(0.2),
          ),
          child: Icon(
            icon,
            size: SizeConfig.defualtSize! * 3,
            color: primaryColor,
          ),
        ),
        SizedBox(height: SizeConfig.defualtSize! * 0.8),
        Text(
          title,
          style: TextStyle(
            fontSize: SizeConfig.defualtSize! * 1.8,
            color: primaryColor,
          ),
        ),
        SizedBox(height: SizeConfig.defualtSize! * 0.5),
        Text(
          value,
          style: TextStyle(
            fontSize: SizeConfig.defualtSize! * 1.6,
            fontWeight: FontWeight.bold,
            color: blockColor,
          ),
        ),
      ],
    );
  }
}