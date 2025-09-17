// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:schoolo_teacher/core/utils/constants.dart';
// import 'package:schoolo_teacher/core/utils/size_config.dart';
// import 'package:schoolo_teacher/core/utils/strings.dart';
// import 'package:schoolo_teacher/core/widgets/custom_snackbar.dart';
// import 'package:schoolo_teacher/core/widgets/custom_text_field.dart';
// import 'package:schoolo_teacher/core/widgets/section_header.dart';
// import 'package:schoolo_teacher/core/widgets/space_widget.dart';
// import 'package:schoolo_teacher/features/auth/data/models/auth_model.dart';
// import 'package:schoolo_teacher/features/profile/presentation/bloc/teacher_profile_bloc.dart';

// import '../../../../core/widgets/day_selector.dart';

// class EditProfileBody extends StatefulWidget {
//   final TeacherModel teacher;
//   final String accessToken;
//   final Function(TeacherModel) onSave;

//   const EditProfileBody({
//     super.key,
//     required this.teacher,
//     required this.onSave,
//     required this.accessToken,
//   });

//   @override
//   State<EditProfileBody> createState() => _EditProfileBodyState();
// }

// class _EditProfileBodyState extends State<EditProfileBody> {
//   late TextEditingController _addressController;
//   late List<String> _selectedDays;
//   final _formKey = GlobalKey<FormState>();

//   @override
//   void initState() {
//     super.initState();
//     _addressController = TextEditingController(
//       text: widget.teacher.roleinfo?.address,
//     );

//     _selectedDays =
//         widget.teacher.availability
//             ?.map((day) => day.dayName ?? '')
//             .where((day) => day.isNotEmpty)
//             .toList() ??
//         [];
//   }

//   @override
//   void dispose() {
//     _addressController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return SingleChildScrollView(
//       padding: const EdgeInsets.all(16),
//       child: Form(
//         key: _formKey,
//         child: Column(
//           children: [
//             // Address Field
//             CustomTextField(
//               controller: _addressController,
//               label: 'Address',
//               prefixIcon: Icons.location_on_outlined,
//               validator: (v) => v!.isEmpty ? 'Please Enter the Address' : null,
//               borderRadius: 15,
//               focusBorderColor: primaryColor,
//               contentPadding: const EdgeInsets.symmetric(
//                 horizontal: 16,
//                 vertical: 14,
//               ),
//             ),
//             const VerticalSpace(3),

//             // Availability Section
//             SectionHeader(title: 'Working Days', padding: EdgeInsets.zero),
//             const VerticalSpace(2),
//             DaySelector(
//               availableDays: Strings.availableDays,
//               initialSelectedDays: _selectedDays,
//               primaryColor: primaryColor,
//               onDaysChanged: (selectedDays) {
//                 setState(() {
//                   _selectedDays = selectedDays;
//                 });
//               },
//               title: 'Select availability days',
//               selectedLabel: 'Selected Days: ',
//               borderRadius: 16,
//               spacing: 10,
//               runSpacing: 10,
//               titleStyle: TextStyle(
//                 color: primaryColor,
//                 fontWeight: FontWeight.bold,
//                 fontSize: SizeConfig.screenWidth! / 26,
//               ),
//             ),
//             if (_selectedDays.isNotEmpty)
//               Padding(
//                 padding: const EdgeInsets.only(top: 8),
//                 child: Text(
//                   'You selected: ${_selectedDays.length} days',
//                   style: TextStyle(color: primaryColor, fontSize: 12),
//                 ),
//               ),
//             const VerticalSpace(2),

//             // Submit Button
//             SizedBox(
//               width: double.infinity,
//               child: ElevatedButton(
//                 onPressed: _submitForm,
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: primaryColor,
//                   padding: const EdgeInsets.symmetric(vertical: 16),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   elevation: 2,
//                 ),
//                 child: Text(
//                   'Save Data',
//                   style: TextStyle(
//                     fontSize: SizeConfig.screenWidth! / 24,
//                     fontWeight: FontWeight.bold,
//                     letterSpacing: 0.5,
//                     color: Colors.white,
//                   ),
//                 ),
//               ),
//             ),
//             const VerticalSpace(2),
//           ],
//         ),
//       ),
//     );
//   }

//   void _submitForm() {
//     if (_formKey.currentState!.validate()) {
//       if (_selectedDays.isEmpty) {
//         CustomSnackBar.showInfo(
//           context: context,
//           message: 'Please select working days',
//         );

//         return;
//       }

//       // Create new Availability list
//       final availabilityList = _selectedDays.map((day) {
//         return Availability(
//           dayOfWeek: Strings.availableDays.indexOf(day) + 1,
//           dayName: day,
//         );
//       }).toList();

//       // Check if data actually changed
//       final currentAddress = widget.teacher.roleinfo?.address ?? '';
//       final currentDays =
//           widget.teacher.availability
//               ?.map((a) => a.dayName ?? '')
//               .where((day) => day.isNotEmpty)
//               .toList() ??
//           [];

//       final addressChanged = _addressController.text != currentAddress;
//       final daysChanged = !_areListsEqual(currentDays, _selectedDays);

//       if (!addressChanged && !daysChanged) {
//         CustomSnackBar.showError(
//           context: context,
//           message: 'No changes to save',
//         );

//         return;
//       }

//       // Create updated TeacherModel
//       final updatedTeacher = widget.teacher.copyWith(
//         roleinfo: RoleInfo(
//           address: _addressController.text,
//           specialization: widget.teacher.roleinfo?.specialization,
//           availability: availabilityList,
//         ),
//       );

//       debugPrint('Sending updated teacher: ${updatedTeacher.toJson()}');

//       showDialog(
//         context: context,
//         barrierDismissible: false,
//         builder: (context) => const Center(child: CircularProgressIndicator()),
//       );

//       // Listen for the update response
//       BlocListener<TeacherProfileBloc, TeacherProfileState>(
//         listener: (context, state) {
//           if (state is TeacherProfileUpdated) {
//             Navigator.of(context).pop(); // Close loading dialog
//             Navigator.of(
//               context,
//             ).pop(state.teacher); // Return to profile with updated data
//           }
//           if (state is TeacherProfileError) {
//             CustomSnackBar.showError(context: context, message: state.message);
//           }
//         },
//         child: const SizedBox.shrink(),
//       );

//       // Send the update event
//       context.read<TeacherProfileBloc>().add(
//         UpdateProfileEvent(updatedTeacher, accessToken: widget.accessToken),
//       );
//     }
//   }

//   bool _areListsEqual(List<String> list1, List<String> list2) {
//     if (list1.length != list2.length) return false;

//     final set1 = list1.toSet();
//     final set2 = list2.toSet();

//     return set1.difference(set2).isEmpty && set2.difference(set1).isEmpty;
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:schoolo_teacher/core/utils/constants.dart';
import 'package:schoolo_teacher/core/utils/size_config.dart';
import 'package:schoolo_teacher/core/utils/strings.dart';
import 'package:schoolo_teacher/core/widgets/custom_snackbar.dart';
import 'package:schoolo_teacher/core/widgets/custom_text_field.dart';
import 'package:schoolo_teacher/core/widgets/section_header.dart';
import 'package:schoolo_teacher/core/widgets/space_widget.dart';
import 'package:schoolo_teacher/features/auth/data/models/auth_model.dart';
import 'package:schoolo_teacher/features/profile/presentation/bloc/teacher_profile_bloc.dart';

import '../../../../core/widgets/day_selector.dart';

class EditProfileBody extends StatefulWidget {
  final TeacherModel teacher;
  final String accessToken;
  final Function(TeacherModel) onSave;

  const EditProfileBody({
    super.key,
    required this.teacher,
    required this.onSave,
    required this.accessToken,
  });

  @override
  State<EditProfileBody> createState() => _EditProfileBodyState();
}

class _EditProfileBodyState extends State<EditProfileBody> {
  late TextEditingController _addressController;
  late List<String> _selectedDays;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _addressController = TextEditingController(
      text: widget.teacher.roleinfo?.address,
    );

    _selectedDays =
        widget.teacher.availability
            ?.map((day) => day.dayName ?? '')
            .where((day) => day.isNotEmpty)
            .toList() ??
        [];
  }

  @override
  void dispose() {
    _addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            // Address Field
            CustomTextField(
              controller: _addressController,
              label: 'Address',
              prefixIcon: Icons.location_on_outlined,
              validator: (v) => v!.isEmpty ? 'Please Enter the Address' : null,
              borderRadius: 15,
              focusBorderColor: primaryColor,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 14,
              ),
            ),
            const VerticalSpace(3),

            // Availability Section
            SectionHeader(title: 'Working Days', padding: EdgeInsets.zero),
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
    );
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      if (_selectedDays.isEmpty) {
        CustomSnackBar.showInfo(
          context: context,
          message: 'Please select working days',
        );
        return;
      }

      // Create new Availability list
      final availabilityList = _selectedDays.map((day) {
        return Availability(
          dayOfWeek: Strings.availableDays.indexOf(day) + 1,
          dayName: day,
        );
      }).toList();

      // Check if data actually changed
      final currentAddress = widget.teacher.roleinfo?.address ?? '';
      final currentDays =
          widget.teacher.availability
              ?.map((a) => a.dayName ?? '')
              .where((day) => day.isNotEmpty)
              .toList() ??
          [];

      final addressChanged = _addressController.text != currentAddress;
      final daysChanged = !_areListsEqual(currentDays, _selectedDays);

      if (!addressChanged && !daysChanged) {
        CustomSnackBar.showError(
          context: context,
          message: 'No changes to save',
        );
        return;
      }

      // Create updated TeacherModel
      final updatedTeacher = widget.teacher.copyWith(
        roleinfo: RoleInfo(
          address: _addressController.text,
          specialization: widget.teacher.roleinfo?.specialization,
          availability: availabilityList,
        ),
        availability: availabilityList, // إضافة availability مباشرة أيضاً
      );

      debugPrint('Sending updated teacher: ${updatedTeacher.toJson()}');
      debugPrint('RoleInfo JSON: ${updatedTeacher.roleinfo?.toJson()}');
      debugPrint('Availability: ${updatedTeacher.availability?.map((e) => e.toJson()).toList()}');

      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(child: CircularProgressIndicator()),
      );

      // Send the update event
      context.read<TeacherProfileBloc>().add(
        UpdateProfileEvent(updatedTeacher, accessToken: widget.accessToken),
      );
    }
  }

  bool _areListsEqual(List<String> list1, List<String> list2) {
    if (list1.length != list2.length) return false;

    // استخدام Set للمقارنة بدون اعتبار للترتيب
    final set1 = list1.toSet();
    final set2 = list2.toSet();

    return set1.difference(set2).isEmpty && set2.difference(set1).isEmpty;
  }
}