// import 'package:easy_localization/easy_localization.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:schoolo_teacher/features/auth/data/models/auth_model.dart';
// import 'package:schoolo_teacher/features/profile/presentation/bloc/teacher_profile_bloc.dart';
// import 'package:schoolo_teacher/features/profile/presentation/widget/edit_profile_body.dart';
// class EditProfilePage extends StatelessWidget {
//   final TeacherModel teacher;
//   final String accessToken;

//   const EditProfilePage({Key? key, required this.teacher, required this.accessToken}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return BlocListener<TeacherProfileBloc, TeacherProfileState>(
//       listener: (context, state) {
//         if (state is TeacherProfileUpdated) {
//           Navigator.pop(context, state.teacher); // إغلاق الصفحة مع البيانات المحدثة
//          Navigator.of(context).pop(state.teacher); // Close edit page

//         }if (state is TeacherProfileError) {
//         Navigator.of(context).pop(); // Close loading dialog
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text(state.message)),
//         );
//       }

//       },
//       child: Scaffold(
//         appBar: AppBar(
//           title: Text('edit_profile.title'.tr()),
//         ),
//         body: EditProfileBody(
//           accessToken: accessToken,
//           teacher: teacher,
//           onSave: (updatedTeacher) {
//             context.read<TeacherProfileBloc>().add(
//               UpdateProfileEvent(updatedTeacher, accessToken: accessToken),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:schoolo_teacher/core/widgets/custom_app_bar.dart';
import 'package:schoolo_teacher/core/widgets/custom_snackbar.dart';
import 'package:schoolo_teacher/features/auth/data/models/auth_model.dart';
import 'package:schoolo_teacher/features/profile/presentation/bloc/teacher_profile_bloc.dart';
import 'package:schoolo_teacher/features/profile/presentation/widget/edit_profile_body.dart';

class EditProfilePage extends StatelessWidget {
  final TeacherModel teacher;
  final String accessToken;

  const EditProfilePage({
    Key? key,
    required this.teacher,
    required this.accessToken,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocListener<TeacherProfileBloc, TeacherProfileState>(
      listener: (context, state) {
        if (state is TeacherProfileUpdated) {
          Navigator.pop(context, state.teacher);

          Navigator.of(context).pop();
        }
        if (state is TeacherProfileError) {
          Navigator.of(context).pop();
          CustomSnackBar.showError(context: context, message: state.message);
        }
      },
      child: Scaffold(
        appBar: CustomAppBar(title: 'edit_profile.title'.tr()),
        body: EditProfileBody(
          accessToken: accessToken,
          teacher: teacher,
          onSave: (updatedTeacher) {
            context.read<TeacherProfileBloc>().add(
              UpdateProfileEvent(updatedTeacher, accessToken: accessToken),
            );
          },
        ),
      ),
    );
  }
}
