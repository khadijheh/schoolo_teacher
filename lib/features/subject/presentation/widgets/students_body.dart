// features/student/presentation/pages/students_body.dart
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:schoolo_teacher/core/utils/constants.dart';
import 'package:schoolo_teacher/core/utils/size_config.dart';
import 'package:schoolo_teacher/core/widgets/custom_app_bar.dart';
import 'package:schoolo_teacher/core/widgets/space_widget.dart';
import 'package:schoolo_teacher/features/subject/data/models/student_model.dart';
import 'package:schoolo_teacher/features/subject/presentation/bloc/student_bloc.dart';
import 'package:schoolo_teacher/features/subject/presentation/bloc/student_event.dart';
import 'package:schoolo_teacher/features/subject/presentation/bloc/student_state.dart';

class StudentsBody extends StatefulWidget {
  final int classId;
  final int sectionId;
  final String sectionName;

  const StudentsBody({
    super.key,
    required this.classId,
    required this.sectionId,
    required this.sectionName,
  });

  @override
  State<StudentsBody> createState() => _StudentsBodyState();
}

class _StudentsBodyState extends State<StudentsBody> {
  @override
  void initState() {
    super.initState();
    _loadStudents();
  }

  void _loadStudents() {
    debugPrint('>>> [DEBUG] Initializing students load');
    context.read<StudentBloc>().add(
      LoadStudentsEvent(classId: widget.classId, sectionId: widget.sectionId),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Student  ${widget.sectionName}'.tr()),
      body: BlocBuilder<StudentBloc, StudentState>(
        builder: (context, state) {
          debugPrint('>>> [DEBUG] Current state: ${state.runtimeType}');

          if (state is StudentLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is StudentLoaded) {
            return _buildStudentsList(state.students);
          } else if (state is StudentError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Error-- ${state.message}',
                    style: TextStyle(
                      fontSize: SizeConfig.screenWidth! / 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  VerticalSpace(2),
                  ElevatedButton(
                    onPressed: _loadStudents,
                    child: Text(
                      'Retry'.tr(),
                      style: TextStyle(
                        fontSize: SizeConfig.screenWidth! / 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }
          return const Center(child: Text('اختر قسمًا لعرض الطلاب'));
        },
      ),
    );
  }
  Widget _buildStudentsList(List<StudentModel> students) {
    return RefreshIndicator(
      onRefresh: () async {
        _loadStudents();
      },
      child: ListView.builder(
        padding: EdgeInsets.symmetric(
          vertical: SizeConfig.screenHeight! / 80,
          horizontal: SizeConfig.screenWidth! / 20,
        ),
        itemCount: students.length,
        itemBuilder: (context, index) => _buildStudentListItem(students[index]),
      ),
    );
  }
  Widget _buildStudentListItem(StudentModel student) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: primaryColor.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 5,
            spreadRadius: 1,
          ),
        ],
      ),
      child: ListTile(
        leading: Container(
          width: SizeConfig.screenWidth! / 8,
          height: SizeConfig.screenHeight! / 15,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                primaryColor,
                primaryColor.withOpacity(0.5),
                secondaryColor,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              student.firstName.substring(0, 1),
              style: TextStyle(
                color: Colors.white,
                fontSize: SizeConfig.screenWidth! / 15,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        title: Text(
          student.fullName,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: SizeConfig.screenWidth! / 22,
          ),
        ),
        subtitle: Text(
          "phone: ${student.phoneNumber}",
          style: TextStyle(
            fontSize: SizeConfig.screenWidth! / 28,
            color: primaryColor,
          ),
        ),
        trailing: IconButton(
          icon: Icon(
            Icons.info_outline,
            size: SizeConfig.screenWidth! / 18,
            color: blockColor,
          ),
          onPressed: () => _showStudentDetails(student),
        ),
      ),
    );
  }
  void _showStudentDetails(StudentModel student) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Center(
          child: Text(
            student.fullName,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: primaryColor, // يمكن تغيير اللون حسب تصميمك
            ),
          ),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const VerticalSpace(1),

              _buildDetailRow(Icons.person, ' ${student.fatherName}'),
              const VerticalSpace(1),

              _buildDetailRow(Icons.transgender, ' ${student.gender}'),
              const VerticalSpace(1),

              _buildDetailRow(Icons.location_on, ' ${student.address}'),
              VerticalSpace(1),
              _buildDetailRow(Icons.phone, ' ${student.parentPhone}'),
              const SizedBox(height: 8),
              _buildDetailRow(Icons.cake, ' ${student.dateOfBirth}'),
              const VerticalSpace(1),

              _buildDetailRow(Icons.info, ' ${student.studentStatus}'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            style: TextButton.styleFrom(
              foregroundColor: Colors.white,
              backgroundColor: primaryColor, 
            ),
            child:  Text('close'.tr()),
          ),
        ],
      ),
    );
  }
  Widget _buildDetailRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: SizeConfig.defualtSize!*2.5, color: primaryColor),
        const HorizontalSpace(3),
        Expanded(child: Text(text, style:  TextStyle(fontSize: SizeConfig.screenWidth!/25))),
      ],
    );
  }
}
