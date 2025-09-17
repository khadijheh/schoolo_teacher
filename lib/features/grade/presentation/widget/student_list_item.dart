import 'dart:math';

import 'package:flutter/material.dart';
import 'package:schoolo_teacher/features/exam/data/model/exam_model.dart';
import '../../../../core/utils/constants.dart';
import '../../../../core/utils/size_config.dart';
import 'score_display.dart';
import 'score_input_field.dart';

class StudentListItem extends StatelessWidget {
  final Map<String, dynamic> student;
  final int index;
  final ExamModel exam;
  final TextEditingController scoreController;
  final FocusNode focusNode;
  final VoidCallback onDelete;
  final VoidCallback onEdit;
  final Function(String) onSubmitted;

  const StudentListItem({
    super.key,
    required this.student,
    required this.index,
    required this.exam,
    required this.scoreController,
    required this.focusNode,
    required this.onDelete,
    required this.onEdit,
    required this.onSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onEdit,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: EdgeInsets.symmetric(
          horizontal: SizeConfig.defualtSize! * 1.5,
          vertical: SizeConfig.defualtSize! * 0.5,
        ),
        decoration: BoxDecoration(
          color: primaryColor.withOpacity(0.3),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 6,
              spreadRadius: 1,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: ListTile(
          leading: CircleAvatar(
            radius: 30,
            backgroundColor: _getRandomColor(int.parse(student['id'])),
            child: Text(
              student['name'].substring(0, 1),
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: SizeConfig.defualtSize! * 3,
              ),
            ),
          ),
          title: Text(
            student['name'],
            style: TextStyle(
              color: blockColor,
              fontWeight: FontWeight.bold,
              fontSize: SizeConfig.defualtSize! * 1.8,
            ),
          ),
          subtitle: Text(
            'ID: ${student['id']}',
            style: TextStyle(
              color: primaryColor,
              fontSize: SizeConfig.defualtSize! * 1.4,
            ),
          ),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (student['score'].toString().isNotEmpty)
                IconButton(
                  icon: Icon(
                    Icons.delete,
                    color: Colors.red,
                    size: SizeConfig.defualtSize! * 2.5,
                  ),
                  onPressed: onDelete,
                ),
              SizedBox(width: 8),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(40),
                ),
                width: SizeConfig.defualtSize! * 6,
                height: SizeConfig.defualtSize! * 4,
                child: student['score'].toString().isNotEmpty
                    ? ScoreDisplay(
                        score: student['score'],
                        examTotalMarks: exam.totalMarks,
                      )
                    : ScoreInputField(
                        controller: scoreController,
                        focusNode: focusNode,
                        onSubmitted: onSubmitted,
                      ),
              ),
            ],
          ),
          contentPadding: EdgeInsets.symmetric(
            horizontal: SizeConfig.defualtSize! * 1.5,
          ),
        ),
      ),
    );
  }

  Color _getRandomColor(int seed) {
    final random = Random(seed);
    return Color.fromRGBO(
      (125 + random.nextInt(300)),
      125 + random.nextInt(300),
      125 + random.nextInt(170),
      1,
    );
  }
}