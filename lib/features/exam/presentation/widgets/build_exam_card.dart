import 'package:flutter/material.dart';
import 'package:schoolo_teacher/core/utils/constants.dart';
import 'package:schoolo_teacher/core/utils/size_config.dart';
import 'package:schoolo_teacher/core/widgets/space_widget.dart';
import 'package:schoolo_teacher/features/exam/data/model/exam_model.dart';

class ExamCard extends StatelessWidget {
  final ExamModel exam;
  final String subjectName;
  final VoidCallback onTap;

  const ExamCard({
    super.key,
    required this.exam,
    required this.subjectName,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 20,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Column(
          children: [
            _buildHeader(),
            Expanded(child: _buildBody()),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      height: SizeConfig.defualtSize! * 15,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        gradient: LinearGradient(
          colors: _getExamGradient(exam.examType),
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              _getExamIcon(exam.examType),
              size: SizeConfig.defualtSize! * 7,
              color: Colors.white,
            ),
            const VerticalSpace(1),
            Text(
              exam.examType.toUpperCase(),
              style: TextStyle(
                color: Colors.white,
                fontSize: SizeConfig.defualtSize! * 3,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody() {
    return Container(
      color: primaryColor.withOpacity(0.2),
      height: SizeConfig.screenHeight! * 0.47,
      child: Padding(
        padding: EdgeInsets.all(SizeConfig.defualtSize! * 3),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '$subjectName - ${exam.targetClassName}',
              style: TextStyle(
                fontSize: SizeConfig.defualtSize! * 2,
                fontWeight: FontWeight.bold,
                color: Colors.grey.shade600,
              ),
            ),
            const VerticalSpace(1.5),
            if (exam.streamTypeDisplay != null) ...[
              Text(
                exam.streamTypeDisplay!,
                style: TextStyle(
                  fontSize: SizeConfig.defualtSize! * 1.8,
                  color: Colors.grey.shade600,
                ),
              ),
              const VerticalSpace(0.5),
            ],
            Text(
              '${exam.academicYearName} - ${exam.academicTermName}',
              style: TextStyle(
                fontSize: SizeConfig.defualtSize! * 1.5,
                color: Colors.grey.shade600,
              ),
            ),
            const VerticalSpace(2),
            const Divider(),
            const VerticalSpace(4),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildDetailItem(
                  icon: Icons.calendar_today,
                  text: '${exam.examDate.day}/${exam.examDate.month}/${exam.examDate.year}',
                ),
                _buildDetailItem(
                  icon: Icons.score,
                  text: '${exam.totalMarks}',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailItem({required IconData icon, required String text}) {
    return Row(
      children: [
        Icon(icon, size: SizeConfig.defualtSize! * 3, color: primaryColor),
        const SizedBox(width: 5),
        Text(
          text,
          style: TextStyle(
            fontSize: SizeConfig.defualtSize! * 2,
            color: Colors.grey.shade700,
          ),
        ),
      ],
    );
  }

  List<Color> _getExamGradient(String examType) {
    switch (examType.toLowerCase()) {
      case 'midterm':
        return [
          primaryColor,
          Colors.blueAccent.shade400,
          secondaryColor.withOpacity(0.6),
        ];
      case 'final':
        return [
          Colors.red.shade600,
          primaryColor.withOpacity(0.7),
          Colors.deepPurpleAccent.withOpacity(0.6),
        ];
      case 'quiz':
        return [
          Colors.orange.shade700,
          primaryColor.withOpacity(0.7),
          secondaryColor.withOpacity(0.5),
        ];
      default:
        return [
          primaryColor,
          Colors.blueAccent,
          secondaryColor.withOpacity(0.6),
        ];
    }
  }

  IconData _getExamIcon(String examType) {
    switch (examType.toLowerCase()) {
      case 'midterm':
        return Icons.assignment_turned_in;
      case 'final':
        return Icons.assignment;
      case 'quiz':
        return Icons.quiz;
      default:
        return Icons.school;
    }
  }
}