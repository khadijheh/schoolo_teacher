import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:schoolo_teacher/core/utils/constants.dart';
import 'package:schoolo_teacher/core/utils/size_config.dart';
import 'package:schoolo_teacher/core/utils/strings.dart';
import 'package:schoolo_teacher/core/widgets/custom_text_field.dart';
import 'package:schoolo_teacher/core/widgets/day_selector.dart';
import 'package:schoolo_teacher/core/widgets/profile_picture_picker.dart';
import 'package:schoolo_teacher/core/widgets/section_header.dart';
import 'package:schoolo_teacher/core/widgets/space_widget.dart';
import 'package:schoolo_teacher/features/auth/data/models/auth_model.dart';
import 'package:schoolo_teacher/features/profile/presentation/bloc/teacher_profile_bloc.dart';

class CompleteProfileBody extends StatefulWidget {
  final String phoneNumber;
  final String accessToken;
  final String refreshToken;
  final int userId;

  const CompleteProfileBody({
    super.key,
    required this.phoneNumber,
    required this.accessToken,
    required this.refreshToken,
    required this.userId,
  });

  @override
  State<CompleteProfileBody> createState() => _CompleteProfileBodyState();
}

class _CompleteProfileBodyState extends State<CompleteProfileBody> {
  final _formKey = GlobalKey<FormState>();
  final _addressController = TextEditingController();
  final _specializationController = TextEditingController();
  XFile? profileImage;
  List<String> _selectedDays = [];

  @override
  Widget build(BuildContext context) {
    return BlocListener<TeacherProfileBloc, TeacherProfileState>(
      listener: (context, state) {
        if (state is TeacherProfileUpdated) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Profile updated successfully'),
              duration: Duration(seconds: 2),
            ),
          );
          Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);
        } else if (state is TeacherProfileError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                state.message,
                style: TextStyle(fontSize: SizeConfig.screenWidth! / 35),
              ),
              duration: const Duration(seconds: 2),
            ),
          );
        }
      },
      child: Scaffold(
        backgroundColor: whiteColor,
        appBar: AppBar(
          backgroundColor: whiteColor,
          title: Text(
            'Complete Profile',
            style: TextStyle(
              color: primaryColor,
              fontWeight: FontWeight.bold,
              fontSize: SizeConfig.screenWidth! / 20,
            ),
          ),
          centerTitle: true,
          elevation: 0,
          iconTheme: IconThemeData(color: primaryColor),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: SizeConfig.screenWidth! / 10,
              vertical: SizeConfig.defualtSize! * 2,
            ),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Profile Picture Section
                  Center(
                    child: ProfilePicturePicker(
                      primaryColor: primaryColor,
                      onImagePicked: (image) {
                        setState(() => profileImage = image);
                      },
                    ),
                  ),
                  const VerticalSpace(4),

                  // Personal Info Section
                  SectionHeader(
                    title: 'Personal Information',
                    padding: EdgeInsets.zero,
                  ),
                  const VerticalSpace(2),

                  // Address Field
                  CustomTextField(
                    controller: _addressController,
                    label: 'Address',
                    prefixIcon: Icons.location_on_outlined,
                    validator: (v) =>
                        v!.isEmpty ? 'Please Enter the Address' : null,
                    borderRadius: 15,
                    focusBorderColor: primaryColor,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                  ),
                  const VerticalSpace(3),

                  // Availability Section
                  SectionHeader(
                    title: 'Working Days',
                    padding: EdgeInsets.zero,
                  ),
                  const VerticalSpace(2),
                  DaySelector(
                    availableDays: Strings.availableDays,
                    initialSelectedDays: _selectedDays,
                    primaryColor: primaryColor,
                    onDaysChanged: (selectedDays) {
                      setState(() {
                        _selectedDays = selectedDays;
                      });
                    },
                    title: 'Select availability days',
                    selectedLabel: 'Selected Days: ',
                    borderRadius: 16,
                    spacing: 10,
                    runSpacing: 10,
                    titleStyle: TextStyle(
                      color: primaryColor,
                      fontWeight: FontWeight.bold,
                      fontSize: SizeConfig.screenWidth! / 26,
                    ),
                  ),
                  if (_selectedDays.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text(
                        'You selected: ${_selectedDays.length} days',
                        style: TextStyle(color: primaryColor, fontSize: 12),
                      ),
                    ),
                  const VerticalSpace(2),

                  // Submit Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _submitForm,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 2,
                      ),
                      child: Text(
                        'Save Data',
                        style: TextStyle(
                          fontSize: SizeConfig.screenWidth! / 24,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.5,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  const VerticalSpace(2),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      if (_selectedDays.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please select at least one working day'),
            duration: Duration(seconds: 2),
          ),
        );
        return;
      }

      debugPrint('[CompleteProfile] Creating TeacherModel with data:');
      debugPrint('- Phone: ${widget.phoneNumber}');
      debugPrint('- Address: ${_addressController.text}');
      debugPrint('- Days: $_selectedDays');
      debugPrint('- UserId: ${widget.userId}');

      // تحويل الأيام المختارة إلى قائمة Availability
      final availabilityList = _selectedDays.map((day) {
        return Availability(
          dayOfWeek: Strings.availableDays.indexOf(day) + 1,
          dayName: day,
        );
      }).toList();

      final teacher = TeacherModel(
        id: widget.userId,
        phoneNumber: widget.phoneNumber,
        roleinfo: RoleInfo(
          address: _addressController.text,
          availability: availabilityList,
        ),
        availability: availabilityList, 
      );

      debugPrint('[CompleteProfile] TeacherModel JSON: ${teacher.toJson()}');
      debugPrint('[CompleteProfile] RoleInfo JSON: ${teacher.roleinfo?.toJson()}');
      debugPrint('[CompleteProfile] Availability: ${teacher.availability?.map((e) => e.toJson()).toList()}');

      context.read<TeacherProfileBloc>().add(
        UpdateProfileEvent(
          teacher,
          accessToken: widget.accessToken,
        ),
      );
    }
  }

  @override
  void dispose() {
    _addressController.dispose();
    _specializationController.dispose();
    super.dispose();
  }
}