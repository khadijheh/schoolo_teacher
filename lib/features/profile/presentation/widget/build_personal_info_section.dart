import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:schoolo_teacher/core/utils/constants.dart';
import 'package:schoolo_teacher/core/utils/size_config.dart';
import 'package:schoolo_teacher/core/widgets/space_widget.dart';
import 'package:schoolo_teacher/features/auth/data/models/auth_model.dart';
import 'package:schoolo_teacher/features/profile/presentation/widget/build_availability_chips.dart';
import 'package:schoolo_teacher/features/profile/presentation/widget/build_interactive_info_tile.dart';

class BuildPersonalInfoSection extends StatelessWidget {
  final TeacherModel teacher;
  final BuildContext context;
  const BuildPersonalInfoSection({
    super.key,
    required this.teacher,
    required this.context,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.screenWidth! / 20,
        vertical: SizeConfig.screenHeight! / 59,
      ),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                primaryColor,
                secondaryColor.withOpacity(0.4),
                Colors.grey[50]!,
                primaryColor.withOpacity(0.4),
              ],
            ),
          ),

          child: Padding(
            padding: EdgeInsets.all(SizeConfig.defualtSize!),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.person_outline,
                      color: primaryColor,
                      size: SizeConfig.defualtSize! * 5,
                    ),
                    HorizontalSpace(1),
                    Text(
                      'profile.personal_info'.tr(),
                      style: TextStyle(
                        fontSize: SizeConfig.screenWidth! / 15,
                        fontWeight: FontWeight.bold,
                        color: primaryColor,
                      ),
                    ),
                  ],
                ),
                const VerticalSpace(1.5),
                BuildInteractiveInfoTile(
                  context: context,
                  icon: Icons.phone,
                  titleKey: 'profile.phone'.tr(),
                  value: teacher.phoneNumber ?? "",
                  color: Colors.green,
                  showCopyButton: true,
                ),
                BuildInteractiveInfoTile(
                  context: context,
                  icon: Icons.perm_identity,
                  titleKey: 'profile.id'.tr(),
                  value: teacher.id.toString(),
                  color: Colors.blueGrey,
                  showCopyButton: false,
                ),
                if (teacher.roleinfo!.specialization != null)
                  BuildInteractiveInfoTile(
                   context:  context,
              icon:       Icons.work,
                titleKey:     'profile.specialization'.tr(),
               value:      teacher.roleinfo!.specialization!,
                color:     Colors.blue,showCopyButton: false,
                  ),
                if (teacher.roleinfo!.address != null)
                  BuildInteractiveInfoTile(
                    context: context,
                    icon: Icons.location_on,
                    titleKey: 'profile.address'.tr(),
                    value: teacher.roleinfo!.address!,
                    color: Colors.red,
                    showCopyButton: false,
                  ),
                BuildInteractiveInfoTile(
                  context: context,
                  icon: Icons.verified_user,
                  titleKey: 'profile.status'.tr(),
                  value: teacher.isActive ?? false
                      ? 'profile.active'.tr()
                      : 'profile.inactive'.tr(),
                  color: teacher.isActive ?? false
                      ? Colors.green
                      : Colors.orange,
                      showCopyButton: false,
                ),

                if (teacher.availability != null &&
                    teacher.availability!.isNotEmpty)
                  BuildAvailabilityChips(
                    availability: teacher.availability!,
                    context: context,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
