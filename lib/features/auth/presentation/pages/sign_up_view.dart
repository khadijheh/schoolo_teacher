import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:schoolo_teacher/core/utils/size_config.dart';
import 'package:schoolo_teacher/features/auth/data/models/auth_model.dart';
import 'package:schoolo_teacher/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:schoolo_teacher/features/auth/presentation/pages/complete_profile_view.dart';
import 'package:schoolo_teacher/features/auth/presentation/widgets/new_password_body.dart';
import 'package:schoolo_teacher/features/auth/presentation/widgets/sign_up_body.dart';

class SignUpView extends StatefulWidget {
  const SignUpView({super.key});

  @override
  State<SignUpView> createState() => _SignUpViewState();
}

class _SignUpViewState extends State<SignUpView> {
  final GlobalKey<ScaffoldMessengerState> _scaffoldMessengerKey = GlobalKey();
  bool _isMounted = false;

  @override
  void initState() {
    super.initState();
    _isMounted = true;
  }

  @override
  void dispose() {
    _isMounted = false;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaffoldMessenger(
      key: _scaffoldMessengerKey,
      child: Scaffold(
        body: BlocListener<AuthBloc, AuthState>(
          listener: (context, state) => _handleAuthState(context, state),
          child: const SignUpBody(),
        ),
      ),
    );
  }

  void _handleAuthState(BuildContext context, AuthState state) {
    if (!_isMounted) return;

    if (state is AuthError) {
      _showErrorMessage(state.message);
      if (state.message.contains('تم تأكيد رقم الهاتف لهذا المستخدم بالفعل')) {
        context.read<AuthBloc>().add(SendOtpEvent(state.message.split(' ')[0]));
      }
    } else if (state is OtpVerifiedState) {
      _navigateToNewPassword(context, state.phoneNumber);
    } else if (state is PhoneAlreadyVerified) {
      _showErrorMessage('تم تأكيد هذا الرقم بالفعل، الرجاء تسجيل الدخول');
    } else if (state is AuthSuccess) {
      _navigateToCompleteProfile(context, state.token);
    }
  }

  void _navigateToNewPassword(BuildContext context, String phoneNumber) {
    if (!_isMounted) return;

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) =>
            NewPasswordBody(phone: phoneNumber, isForgotPassword: false),
      ),
    );
  }

  void _navigateToCompleteProfile(BuildContext context, TokenModel token) {
    if (!_isMounted) return;

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => CompleteProfileView(
          accessToken: token.access,
          refreshToken: token.refresh,
          userId: token.userId,
          phoneNumber: token.phoneNumber,
        ),
      ),
    );
  }

  void _showErrorMessage(String message) {
    if (!_isMounted) return;

    _scaffoldMessengerKey.currentState?.showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.warning, color: Colors.white),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                message,
                style: TextStyle(fontSize: SizeConfig.screenWidth! / 35),
              ),
            ),
          ],
        ),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 4),
        action: message.contains('تم تأكيد رقم الهاتف لهذا المستخدم بالفعل')
            ? SnackBarAction(
                label: 'تسجيل الدخول',
                onPressed: () {
                  if (!_isMounted) return;
                  Navigator.of(context).pushReplacementNamed("signIn");
                },
              )
            : null,
      ),
    );
  }
}
