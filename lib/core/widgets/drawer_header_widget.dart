import 'package:flutter/material.dart';
import 'package:schoolo_teacher/core/utils/constants.dart';
import 'package:schoolo_teacher/core/utils/size_config.dart';
import 'package:schoolo_teacher/core/widgets/space_widget.dart';
import 'package:schoolo_teacher/core/widgets/theme_toggle.dart';

// ignore: must_be_immutable
class DrawerHeaderWidget extends StatelessWidget {
  final double animationValue;
  final VoidCallback onToggleTheme;
  final ThemeMode themeMode;
  String? teacherName;

  DrawerHeaderWidget({
    super.key,
    required this.animationValue,
    required this.onToggleTheme,
    required this.themeMode,
    this.teacherName,
  });

  @override
  Widget build(BuildContext context) {
    return DrawerHeader(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            // ignore: deprecated_member_use
            primaryColor.withOpacity(0.9),
            animationValue > 0.5
                // ignore: deprecated_member_use
                ? secondaryColor.withOpacity(0.7)
                // ignore: deprecated_member_use
                : primaryColor.withOpacity(0.95),
          ],
        ),
        boxShadow: [
          BoxShadow(
            // ignore: deprecated_member_use
            color: Colors.black.withOpacity(0.4),
            blurRadius: 15,
            spreadRadius: 2,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            top: SizeConfig.screenHeight! * 0.04,
            left: SizeConfig.screenWidth! / 1.4888,
            child: Icon(
              Icons.star_border_purple500,
              size: SizeConfig.screenWidth! / 30,
              // ignore: deprecated_member_use
              color: secondaryColor.withOpacity(0.8),
            ),
          ),
          Positioned(
            top: SizeConfig.screenHeight! * 0.01,
            left: SizeConfig.screenWidth! / 3.3,
            child: Icon(
              Icons.star,
              size: SizeConfig.screenWidth! / 25,
              // ignore: deprecated_member_use
              color: whiteColor.withOpacity(0.2),
            ),
          ),
          Positioned(
            top: SizeConfig.screenHeight! * 0.05,
            left: SizeConfig.screenWidth! / 3,
            child: Icon(
              Icons.star,
              size: SizeConfig.screenWidth! / 25,
              // ignore: deprecated_member_use
              color: whiteColor.withOpacity(0.2),
            ),
          ),
          Positioned(
            top: SizeConfig.screenHeight! * 0.1,
            left: SizeConfig.screenWidth! / 3.1,
            child: Icon(
              Icons.star,
              size: SizeConfig.screenWidth! / 25,
              // ignore: deprecated_member_use
              color: whiteColor.withOpacity(0.2),
            ),
          ),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: SizeConfig.screenWidth! * 0.3,
                    height: SizeConfig.screenHeight! * 0.16,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        // ignore: deprecated_member_use
                        color: whiteColor.withOpacity(0.9),
                        width: 2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          // ignore: deprecated_member_use
                          color: Colors.black.withOpacity(0.4),
                          blurRadius: 12,
                          offset: Offset(0, 6),
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                    child: ClipOval(child: _buildDefaultTeacherImage()),
                  ),

                  ThemeToggle(
                    onToggleTheme: onToggleTheme,
                    themeMode: themeMode,
                  ),
                ],
              ),

              const VerticalSpace(1),

              //
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDefaultTeacherImage() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            // ignore: deprecated_member_use
            primaryColor.withOpacity(0.7),
            // ignore: deprecated_member_use
            secondaryColor.withOpacity(0.7),
          ],
        ),
      ),
      child: Center(
        child: Image.asset(
          'images/logoo.png',
          width: SizeConfig.screenWidth! * 0.8,
          height: SizeConfig.screenHeight! * 1,
        ),
      ),
    );
  }
}
