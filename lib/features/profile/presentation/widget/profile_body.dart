import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:schoolo_teacher/core/utils/constants.dart';
import 'package:schoolo_teacher/core/utils/size_config.dart';
import 'package:schoolo_teacher/core/widgets/space_widget.dart';
import 'package:schoolo_teacher/features/auth/data/models/auth_model.dart';
import 'package:schoolo_teacher/features/profile/presentation/bloc/teacher_profile_bloc.dart';
import 'package:schoolo_teacher/features/profile/presentation/page/edit_profile_page.dart';
import 'package:schoolo_teacher/features/profile/presentation/widget/build_personal_info_section.dart';
import 'package:schoolo_teacher/features/profile/presentation/widget/build_profile_header.dart';

class ProfileBody extends StatefulWidget {
  final String accessToken;

  const ProfileBody({super.key, required this.accessToken});

  @override
  _ProfileBodyState createState() => _ProfileBodyState();
}

class _ProfileBodyState extends State<ProfileBody> {
  File? selectedImage;
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TeacherProfileBloc, TeacherProfileState>(
      listener: (context, state) {
        if (state is TeacherProfileError) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      builder: (context, state) {
        if (state is TeacherProfileLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is TeacherProfileLoaded || state is TeacherProfileUpdated) {
          final teacher = state is TeacherProfileLoaded
              ? state.teacher
              : (state as TeacherProfileUpdated).teacher;

          return buildProfileView(teacher, context, widget.accessToken);
        }

        return _buildInitialView();
      },
    );
  }
 
  Widget _buildInitialView() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [Text('No profile data available')],
      ),
    );
  }
}

Widget buildProfileView(
  TeacherModel teacher,
  BuildContext context,
  String accessToken,
) {
  debugPrint('Teacher data in UI: ${teacher.toJson()}');
  return Scaffold(
    body: Stack(
      children: [
   
         Positioned(
        bottom: -SizeConfig.screenHeight! / 15,
        right: -SizeConfig.screenWidth! / 9,
        child: Container(
          width: SizeConfig.screenWidth! / 3,
          height: SizeConfig.screenHeight! / 5,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: primaryColor.withOpacity(0.7),
          ),
        ),
      ),
      Positioned(
        bottom: -SizeConfig.screenHeight! / 15,
        right: -SizeConfig.screenWidth! / 15,
        child: Container(
          width: SizeConfig.screenWidth! / 1.5,
          height: SizeConfig.screenHeight! / 2.5,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: primaryColor.withOpacity(0.3),
          ),
        ),
      ),
      Positioned(
        bottom: SizeConfig.screenHeight! / 15,
        left: -SizeConfig.screenWidth! / 9,
        child: Container(
          width: SizeConfig.screenWidth! * 0.85,
          height: SizeConfig.screenHeight! * 0.8,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: secondaryColor.withOpacity(0.3),
          ),
        ),
      ),
      Positioned(
        top: SizeConfig.screenHeight! / 3,
        left: SizeConfig.screenWidth! / 5,
        child: Container(
          width: SizeConfig.screenWidth! * 0.85,
          height: SizeConfig.screenHeight! * 0.5,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: primaryColor.withOpacity(0.2),
          ),
        ),
      ),
  
   
       CustomScrollView(
          slivers: [
            SliverAppBar(
              expandedHeight: SizeConfig.screenHeight! / 3.5,
              flexibleSpace: FlexibleSpaceBar(
                background: BuildProfileHeader( teacher: teacher),
              ),
              pinned: true,
            ),
            SliverList(
              delegate: SliverChildListDelegate([
                BuildPersonalInfoSection(teacher: teacher, context: context) .animate(onPlay: (controller) => controller.repeat())
              .shimmer(duration: 2000.ms)
              .scaleXY(begin: 0.9, end: 1.0, duration: 2000.ms),
              ]),
            ),
          ],
        ),
               
        Positioned(
          top: SizeConfig.screenHeight! / 9,
          right: SizeConfig.screenWidth! / 15,
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => EditProfilePage(
                    teacher: teacher,
                    accessToken: accessToken,
                  ),
                ),
              ).then((updatedTeacher) {
                if (updatedTeacher != null && updatedTeacher is TeacherModel) {
                  // ignore: use_build_context_synchronously
                  context.read<TeacherProfileBloc>().add(
                    LoadTeacherProfileEvent(accessToken),
                    
                  );
                }
              });
            },
            child: Container(
              padding: EdgeInsets.all(SizeConfig.defualtSize! * 1.25),
              decoration: BoxDecoration(
                color: primaryColor,
                borderRadius: BorderRadius.circular(50),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 6,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.edit,
                    color: Colors.white,
                    size: SizeConfig.defualtSize! * 2,
                  ),
                  HorizontalSpace(0.5),
                  Text(
                    ' Edit',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: SizeConfig.screenWidth! / 25,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
     
      ],
    ),
  );
}

