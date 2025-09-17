import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:schoolo_teacher/app_state.dart';
import 'package:schoolo_teacher/features/auth/data/models/auth_model.dart';
import 'package:schoolo_teacher/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:schoolo_teacher/features/profile/presentation/bloc/teacher_profile_bloc.dart';
import 'package:schoolo_teacher/features/profile/presentation/widget/profile_body.dart';
import 'package:schoolo_teacher/injection_containe.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final token = context.select<AuthBloc, TokenModel?>(
      (bloc) =>
          bloc.state is AuthSuccess ? (bloc.state as AuthSuccess).token : null,
    );

    return BlocProvider(
      create: (context) =>
          getIt<TeacherProfileBloc>()
            ..add(LoadTeacherProfileEvent(token?.access ?? '')),
      child: BlocListener<TeacherProfileBloc, TeacherProfileState>(
        listener: (context, state) {
          if (state is TeacherProfileLoaded || state is TeacherProfileUpdated) {
            final teacher = state is TeacherProfileLoaded
                ? state.teacher
                : (state as TeacherProfileUpdated).teacher;
            Provider.of<AppState>(
              context,
              listen: false,
            ).updateTeacherProfile(teacher);
          }
        },
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: BlocBuilder<TeacherProfileBloc, TeacherProfileState>(
            builder: (context, state) {
              return RefreshIndicator(
                onRefresh: () async {
                  // إعادة تحميل البيانات عند السحب
                  context.read<TeacherProfileBloc>().add(
                    LoadTeacherProfileEvent(token?.access ?? ''),
                  );
                  
                  // انتظار اكتمال التحميل
                  await Future.delayed(Duration(seconds: 2));
                },
                color: Theme.of(context).primaryColor,
                backgroundColor: Colors.white,
                strokeWidth: 3.0,
                displacement: 40.0,
                child: ProfileBody(accessToken: token?.access ?? ''),
              );
            },
          ),
        ),
      ),
    );
  }
}