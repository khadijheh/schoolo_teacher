import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:schoolo_teacher/features/auth/presentation/widgets/complete_profile_body.dart';
import 'package:schoolo_teacher/features/profile/presentation/bloc/teacher_profile_bloc.dart';
import 'package:schoolo_teacher/injection_containe.dart';

class CompleteProfileView extends StatelessWidget {
  final String phoneNumber;
  final String accessToken;
  final String refreshToken;
  final int userId;

  const CompleteProfileView({
    super.key, 
    required this.phoneNumber,
    required this.accessToken,
    required this.refreshToken,
    required this.userId,
  });

  @override
  Widget build(BuildContext context) {
    debugPrint('[CompleteProfileView] Building with: '
        'phone: $phoneNumber, userId: $userId');
    
    return BlocProvider(
      create: (context) => getIt<TeacherProfileBloc>(),
      child: Scaffold(
        body: CompleteProfileBody(
          phoneNumber: phoneNumber,
          accessToken: accessToken,
          refreshToken: refreshToken,
          userId: userId,
        ),
      ),
    );
  }
}