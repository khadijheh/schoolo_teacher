import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:schoolo_teacher/core/utils/constants.dart';
import 'package:schoolo_teacher/core/utils/size_config.dart';
import 'package:schoolo_teacher/core/widgets/space_widget.dart';
import 'package:schoolo_teacher/features/auth/data/models/auth_model.dart';

class BuildAvailabilityChips extends StatelessWidget {
    final List<Availability> availability;
final BuildContext context;
  const BuildAvailabilityChips({super.key, required this.availability, required this.context});

  @override
  Widget build(BuildContext context) {
     return Padding(
    padding: EdgeInsets.symmetric(vertical: SizeConfig.defualtSize! * 0.5),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: SizeConfig.defualtSize! * 4,
              height: SizeConfig.defualtSize! * 4,
              decoration: BoxDecoration(
                color: Colors.purple.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 5,
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: Icon(
                Icons.calendar_today,
                color: Colors.purple,
                size: SizeConfig.defualtSize! * 2,
              ),
            ),
            const HorizontalSpace(1),
            Text(
              'profile.availability'.tr(),
              style: TextStyle(
                fontSize: SizeConfig.defualtSize! * 2,
                color: primaryColor,
              ),
            ),
          ],
        ),
        const VerticalSpace(0.15),
        Center(
          child: Wrap(
            spacing: 5.0,
            children: availability.map((avail) {
              // الحصول على اسم اليوم من رقم اليوم
              return Chip(
                backgroundColor: Colors.purple.withOpacity(0.1),
                label: Text(
                  avail.dayName ?? 'Unknown day',
                  style: TextStyle(color: Colors.purple),
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                  side: BorderSide(color: Colors.purple.withOpacity(0.3)),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    ),
  );
 }
}