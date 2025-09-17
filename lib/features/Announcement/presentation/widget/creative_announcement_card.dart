import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:schoolo_teacher/core/utils/constants.dart';
import 'package:schoolo_teacher/core/utils/size_config.dart';
import 'package:schoolo_teacher/core/widgets/space_widget.dart';
import 'package:schoolo_teacher/features/Announcement/data/model/announcement_model.dart';
import 'package:schoolo_teacher/features/Announcement/presentation/widget/announcement_detail_sheet.dart';
import 'package:schoolo_teacher/features/Announcement/presentation/widget/curved_card_clipper.dart';

class CreativeAnnouncementCard extends StatelessWidget {
  final AnnouncementModel announcement;
  final Color cardColor;
  final Color darkerColor;
  final Color _textColor = Color(0xff333333);

  CreativeAnnouncementCard({
    required this.announcement,
    required this.cardColor,
    required this.darkerColor,
    super.key,
  });

  String _formatDate(DateTime date) {
    return DateFormat('MMM dd, yyyy - hh:mm a').format(date);
  }

  @override
  Widget build(BuildContext context) {
    void showAnnouncementDetails(AnnouncementModel announcement) {
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: blockColor,
        builder: (context) => AnnouncementDetailSheet(
          announcement: announcement,
          darkerColor: darkerColor,
        ),
      );
    }

    return GestureDetector(
      onTap: () => showAnnouncementDetails(announcement),
      child: Container(
        margin: EdgeInsets.symmetric(
          horizontal: SizeConfig.defualtSize! * 1.5,
          vertical: SizeConfig.defualtSize! * 0.8,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(10),
            bottomLeft: Radius.circular(10),
            bottomRight: Radius.circular(30),
          ),
          color: cardColor,
          boxShadow: [
            BoxShadow(
              color: darkerColor.withOpacity(0.2),
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: ClipPath(
          clipper: CurvedCardClipper(),
          child: Padding(
            padding: EdgeInsets.all(SizeConfig.defualtSize! * 2.2),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header with title and type badge
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        announcement.title,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: SizeConfig.defualtSize! * 2.6,
                          color: _textColor,
                          height: 1.3,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    HorizontalSpace(1),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: darkerColor,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        announcement.typeDisplay,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: SizeConfig.defualtSize! * 1.3,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),

                VerticalSpace(2),

                // Content preview
                Text(
                  announcement.description,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: SizeConfig.defualtSize! * 1.8,
                    color: _textColor.withOpacity(0.9),
                    height: 1.4,
                  ),
                ),

                VerticalSpace(2),

                // Footer with date
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: Colors.white.withOpacity(0.85),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.access_time,
                            size: SizeConfig.defualtSize! * 1.5,
                            color: Colors.grey[700],
                          ),
                          HorizontalSpace(0.5),
                          Text(
                            _formatDate(announcement.createdAt),
                            style: TextStyle(
                              fontSize: SizeConfig.defualtSize! * 1.4,
                              color: Colors.grey[700],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
