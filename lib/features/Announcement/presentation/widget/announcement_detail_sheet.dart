import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:schoolo_teacher/core/utils/constants.dart';
import 'package:schoolo_teacher/core/utils/size_config.dart';
import 'package:schoolo_teacher/core/widgets/space_widget.dart';
import 'package:schoolo_teacher/features/Announcement/data/model/announcement_model.dart';
import 'package:schoolo_teacher/features/Announcement/presentation/widget/detail_row_widget.dart';

class AnnouncementDetailSheet extends StatelessWidget {
  final AnnouncementModel announcement;
  final Color darkerColor;
  final Color _textColor = const Color(0xff333333);

  const AnnouncementDetailSheet({
    super.key,
    required this.announcement,
    required this.darkerColor,
  });

  String _formatDate(DateTime date) {
    return DateFormat('MMM dd, yyyy - hh:mm a').format(date);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
  
      body: Column(
        children: [
          // Draggable handle
          Padding(
            padding: EdgeInsets.only(
              top: SizeConfig.screenHeight! / 35,
              bottom: SizeConfig.screenHeight! / 35,
            ),
            child: Center(
              child: Container(
                width: 60,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ),
          ),
            
          // Header with title and close button
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: SizeConfig.screenHeight! / 45,
              vertical: SizeConfig.screenHeight! / 100),
            decoration: BoxDecoration(
              color: Colors.transparent,
              border: Border(
                bottom: BorderSide(color: Colors.grey[200]!, width: 1),
              ),
            ),
            child: Row(
              children: [
                IconButton(
                  icon: Icon(
                    Icons.arrow_back,
                    color: primaryColor,
                    size: SizeConfig.defualtSize! * 3.5,
                  ),
                  onPressed: () => Navigator.pop(context),
                ),
                HorizontalSpace(1),
                Expanded(
                  child: Text(
                    announcement.title,
                    style: TextStyle(
                      fontSize: SizeConfig.defualtSize! * 2,
                      fontWeight: FontWeight.bold,
                      color: primaryColor,
                    ),
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: SizeConfig.defualtSize! * 1,
                    vertical: SizeConfig.defualtSize! * 0.75,
                  ),
                  decoration: BoxDecoration(
                    color: darkerColor,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    announcement.typeDisplay,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: SizeConfig.defualtSize! * 1.5,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(SizeConfig.defualtSize! * 2.5),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Content Section
                  Text(
                    announcement.description,
                    style: TextStyle(
                      fontSize: SizeConfig.defualtSize! * 1.8,
                      color: _textColor.withOpacity(0.9),
                      height: 1.5),
                  ),
            
                  VerticalSpace(3),
                  Container(
                    padding: EdgeInsets.all(SizeConfig.defualtSize! * 0.5),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.access_time,
                          size: SizeConfig.defualtSize! * 2.5,
                          color: darkerColor,
                        ),
                        HorizontalSpace(1),
                        Text(
                          _formatDate(announcement.createdAt),
                          style: TextStyle(
                            fontSize: SizeConfig.defualtSize! * 1.4,
                            color: primaryColor,
                          ),
                        ),
                      ],
                    ),
                  ),
            
                  Divider(thickness: 1, color: primaryColor),
                  VerticalSpace(5),
            
                  // Meta Information Section
                  DetailRow(
                    icon: Icons.category,
                    label: 'Type',
                    value: announcement.typeDisplay,
                  ),
            
                  DetailRow(
                    icon: Icons.people,
                    label: 'Target Audience',
                    value: announcement.targetAudienceDisplay,
                  ),
            
                  DetailRow(
                    icon: Icons.school,
                    label: 'Academic Year',
                    value: announcement.academicYearName,
                  ),
            
                  DetailRow(
                    icon: Icons.date_range,
                    label: 'Term',
                    value: announcement.academicTermName,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}