import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:schoolo_teacher/core/utils/constants.dart';
import 'package:schoolo_teacher/core/utils/size_config.dart';
import 'package:schoolo_teacher/core/widgets/build_logo.dart';
import 'package:schoolo_teacher/core/widgets/password_field.dart';
import 'package:schoolo_teacher/core/widgets/space_widget.dart';
import 'package:schoolo_teacher/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:schoolo_teacher/features/auth/presentation/pages/complete_profile_view.dart';

class NewPasswordBody extends StatefulWidget {
  final String phone;
  final bool isForgotPassword;

  const NewPasswordBody({
    super.key,
    required this.phone,
    required this.isForgotPassword,
  });

  @override
  State<NewPasswordBody> createState() => _NewPasswordBodyState();
}

class _NewPasswordBodyState extends State<NewPasswordBody> {
  final _formKey = GlobalKey<FormState>();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _obscureNewPassword = true;
  bool _obscureConfirmPassword = true;
  bool _isLoading = false;
  late ScaffoldMessengerState _scaffoldMessenger;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _scaffoldMessenger = ScaffoldMessenger.of(context);
  } 

  void _resetPassword() async {
    if (!mounted) return;

    if (_formKey.currentState?.validate() ?? false) {
      if (!mounted) return;
      setState(() => _isLoading = true);
      // print('Phone number to send:------------------------------------ ${widget.phone}');
      // print('Sending: ${widget.phone}, ${_newPasswordController.text}');
      try {
        context.read<AuthBloc>().add(
          ResetPasswordEvent(
            phoneNumber: widget.phone,
            newPassword: _newPasswordController.text,
            confirmPassword: _confirmPasswordController.text,
          ),
        );
      } catch (e) {
        if (mounted) {
          setState(() => _isLoading = false);
          SnackBar(
            behavior: SnackBarBehavior.floating,
            content: Row(
              children: [
                const Icon(Icons.warning, color: Colors.white),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Failed to connect to server',
                    style: TextStyle(fontSize: SizeConfig.screenWidth! / 35),
                  ),
                ),
              ],
            ),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final titleText = widget.isForgotPassword
        ? "Create New Password"
        : "Set Your Password";

    final buttonText = widget.isForgotPassword
        ? "Save Password"
        : "Create Account";

    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (!mounted) return;

        if (state is AuthError) {
          if (!mounted) return;
          setState(() => _isLoading = false);
          _scaffoldMessenger.showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }else if (state is AuthSuccess) {
          setState(() => _isLoading = false);
          // سيتم التعامل مع الانتقال في SignUpView
          debugPrint('AuthSuccess received in NewPasswordBody');
           Navigator.of(context).pushReplacement(
    MaterialPageRoute(
      builder: (_) => CompleteProfileView(
        accessToken: state.token.access,  // استخدم state.token بدلاً من token
        refreshToken: state.token.refresh,
        userId: state.token.userId,
        phoneNumber: state.token.phoneNumber,
      ),
    ),
  );

        }
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: primaryColor),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            widget.isForgotPassword ? "Reset Password" : "Create Account",
            style: TextStyle(
              fontSize: SizeConfig.screenWidth! / 18,
              color: primaryColor,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
        ),
        body: Stack(
          children: [
            SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: SizeConfig.screenWidth! / 20,
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const VerticalSpace(3),
                    BuildLogo(),
                    const VerticalSpace(4),
                    Text(
                      titleText,
                      style: TextStyle(
                        fontSize: SizeConfig.screenWidth! / 15,
                        color: primaryColor,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const VerticalSpace(1),
                    const VerticalSpace(3),
                    PasswordField(
                      controller: _newPasswordController,
                      labelText: 'New Password',
                      obscureText: _obscureNewPassword,
                      onToggleVisibility: () {
                        if (!mounted) return;
                        setState(() {
                          _obscureNewPassword = !_obscureNewPassword;
                        });
                      },
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter new password";
                        }
                        if (value.length < 8) {
                          return "Password must be 8+ characters";
                        }
                        return null;
                      },
                    ),
                    const VerticalSpace(2),
                    PasswordField(
                      controller: _confirmPasswordController,
                      labelText: 'Confirm New Password',
                      obscureText: _obscureConfirmPassword,
                      prefixIcon: Icons.lock_reset_outlined,
                      onToggleVisibility: () {
                        if (!mounted) return;
                        setState(() {
                          _obscureConfirmPassword = !_obscureConfirmPassword;
                        });
                      },
                      validator: (value) {
                        if (value != _newPasswordController.text) {
                          return "Passwords do not match";
                        }
                        return null;
                      },
                    ),
                    const VerticalSpace(3),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: SizeConfig.screenWidth! / 7,
                      ),
                      child: ElevatedButton(
                        onPressed: _isLoading ? null : _resetPassword,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryColor,
                          padding: EdgeInsets.symmetric(
                            vertical: SizeConfig.screenHeight! / 50,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          elevation: 5,
                        ),
                        child: _isLoading
                            ? const CircularProgressIndicator(
                                color: Colors.white,
                              )
                            : Text(
                                buttonText,
                                style: TextStyle(
                                  fontSize: SizeConfig.screenWidth! / 22,
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                      ),
                    ),
                    const VerticalSpace(2),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();

     super.dispose();
  }
  
  void safeSetState(VoidCallback fn) {
    if (mounted) {
      setState(fn);
    }
  }
}
