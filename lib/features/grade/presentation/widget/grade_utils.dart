import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:schoolo_teacher/features/exam/data/model/exam_model.dart';
import 'package:schoolo_teacher/features/grade/presentation/bloc/grade_bloc.dart';
import 'package:schoolo_teacher/features/grade/presentation/bloc/grade_event.dart';
import '../bloc/grade_state.dart';
import '../../../../core/utils/size_config.dart';

class GradeUtils {
  static void showErrorSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
      ),
    );
  }

  static void showSuccessSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
      ),
    );
  }

  static void showWarningSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.orange,
      ),
    );
  }

  static int? findStudentGradeId(GradeState gradeState, String studentId) {
    if (gradeState is GradesLoaded) {
      try {
        final existingGrade = gradeState.grades.firstWhere(
          (grade) => grade.studentId.toString() == studentId,
        );
        return existingGrade.id;
      } catch (e) {
        return null;
      }
    }
    return null;
  }

  static void showDeleteConfirmationDialog({
    required BuildContext context,
    required String studentName,
    required VoidCallback onConfirm,
  }) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Delete Grade',
          style: TextStyle(
            color: Colors.red,
            fontSize: SizeConfig.screenWidth! / 18,
          ),
        ),
        content: Text(
          'Are you sure you want to delete $studentName\'s grade?',
          style: TextStyle(fontSize: SizeConfig.screenWidth! / 30),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: TextStyle(fontSize: SizeConfig.screenWidth! / 20),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              onConfirm();
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: Text(
              'Delete',
              style: TextStyle(fontSize: SizeConfig.screenWidth! / 20),
            ),
          ),
        ],
      ),
    );
  }

  static void showEditGradeDialog({
    required BuildContext context,
    required Map<String, dynamic> student,
    required ExamModel exam,
    required String currentScore,
    required VoidCallback onDelete,
    required Function(double) onSave,
  }) {
    final textController = TextEditingController(text: currentScore);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Edit Grade',
          style: TextStyle(
            fontSize: SizeConfig.screenWidth! / 18,
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: textController,
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: 'Grade (0-${exam.totalMarks})',
                border: const OutlineInputBorder(),
                suffixText: '/${exam.totalMarks}',
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Maximum allowed: ${exam.totalMarks}',
              style: TextStyle(
                color: Colors.grey,
                fontSize: SizeConfig.screenWidth! / 25,
              ),
            ),
          ],
        ),
        actions: [
          if (currentScore.isNotEmpty)
            TextButton(
              onPressed: onDelete,
              child: Text(
                'Delete',
                style: TextStyle(
                  color: Colors.red,
                  fontSize: SizeConfig.screenWidth! / 30,
                ),
              ),
            ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: TextStyle(
                color: Colors.grey,
                fontSize: SizeConfig.screenWidth! / 30,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              final newScore = textController.text;
              if (newScore.isEmpty) {
                showErrorSnackBar(context, 'Please enter a grade');
                return;
              }

              final scoreValue = double.tryParse(newScore);
              if (scoreValue == null) {
                showErrorSnackBar(context, 'Please enter a valid number');
                return;
              }

              if (scoreValue > exam.totalMarks) {
                showErrorSnackBar(
                  context,
                  'Grade cannot exceed ${exam.totalMarks}',
                );
                return;
              }

              if (scoreValue < 0) {
                showErrorSnackBar(context, 'Grade cannot be negative');
                return;
              }

              Navigator.pop(context);
              onSave(scoreValue);
            },
            child: Text(
              'Save',
              style: TextStyle(fontSize: SizeConfig.screenWidth! / 30),
            ),
          ),
        ],
      ),
    );
  }
} 
class GradeOperationsHandler {
  final BuildContext context;
  final ExamModel exam;
  final List<Map<String, dynamic>> students;
  final int sectionId;

  GradeOperationsHandler({
    required this.context,
    required this.exam,
    required this.students,
    required this.sectionId,
  });

  Future<void> validateAndSaveAllScores(
    List<TextEditingController> scoreControllers,
    List<FocusNode> focusNodes,
    Function(bool) setSavingState,
  ) async {
    debugPrint(
      '[UI] Validating and saving grades for ${students.length} students',
    );

    for (int i = 0; i < students.length; i++) {
      final validationError = _validateStudentScore(
        scoreControllers[i].text,
        students[i]['name'],
      );
      if (validationError != null) {
        _showValidationError(validationError, focusNodes[i]);
        return;
      }
    }

    setSavingState(true);
    debugPrint('[UI] Starting to save grades...');

    try {
      final grades = _prepareGradesData(students, scoreControllers);
      _submitGrades(grades);
    } catch (e) {
      debugPrint('[UI] Error in preparing grades: $e');
      GradeUtils.showErrorSnackBar(context, 'Error preparing grades: ${e.toString()}');
      setSavingState(false);
    }
  }

  String? _validateStudentScore(String scoreText, String studentName) {
    if (scoreText.isEmpty) {
      return 'Please enter grade for $studentName';
    }

    final score = double.tryParse(scoreText);
    if (score == null || score < 0 || score > exam.totalMarks) {
      return 'Invalid grade for $studentName (0-${exam.totalMarks})';
    }

    return null;
  }

  void _showValidationError(String error, FocusNode focusNode) {
    GradeUtils.showErrorSnackBar(context, error);
    focusNode.requestFocus();
  }

  List<Map<String, dynamic>> _prepareGradesData(
    List<Map<String, dynamic>> students,
    List<TextEditingController> scoreControllers,
  ) {
    return students.map((student) {
      final index = students.indexOf(student);
      return {
        'student_id': int.parse(student['id']),
        'score': double.parse(scoreControllers[index].text),
      };
    }).toList();
  }

  void _submitGrades(List<Map<String, dynamic>> grades) {
    debugPrint('[UI] Prepared ${grades.length} grades for submission: $grades');
    
    context.read<GradeBloc>().add(
      AddSectionGrades(
        examId: exam.id,
        sectionId: sectionId,
        grades: grades,
      ),
    );
  }
}