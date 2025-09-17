import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/size_config.dart';
import '../../../../core/widgets/custom_snackbar.dart';
import '../../../exam/data/model/exam_model.dart';
import '../../domain/entity/grade_entity.dart';
import '../bloc/grade_event.dart';
import '../widget/grade_utils.dart';
import '../widget/header_section.dart';
import '../widget/save_button.dart';
import '../widget/student_list_item.dart';
import '../widget/students_list_header.dart';
import '../../../subject/presentation/bloc/student_event.dart';
import '../bloc/grade_bloc.dart';
import '../bloc/grade_state.dart';
import '../../../subject/presentation/bloc/student_bloc.dart';
import '../../../subject/presentation/bloc/student_state.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../../subject/data/models/class_model.dart';
import '../../../subject/data/models/section_model.dart';


class ExamDetailsPage extends StatefulWidget {
  final ExamModel exam;
  final ClassModel classItem;
  final SectionModel section;
  final String subject;
  final Function(List<Map<String, dynamic>>) onSaveScores;

  const ExamDetailsPage({
    super.key,
    required this.exam,
    required this.classItem,
    required this.section,
    required this.subject,
    required this.onSaveScores,
  });

  @override
  State<ExamDetailsPage> createState() => _ExamDetailsPageState();
}

class _ExamDetailsPageState extends State<ExamDetailsPage> {
  final List<Map<String, dynamic>> _students = [];
  late List<TextEditingController> _scoreControllers;
  late List<FocusNode> _focusNodes;
  bool _isSaving = false;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scoreControllers = [];
    _focusNodes = [];
    _loadStudents();
    _loadGrades();
  }

  @override
  void dispose() {
    _disposeControllers();
    _scrollController.dispose();
    super.dispose();
  }

  void _disposeControllers() {
    for (final controller in _scoreControllers) {
      controller.dispose();
    }
    for (final node in _focusNodes) {
      node.dispose();
    }
  }

  void _loadStudents() {
    debugPrint(
      '>>> [DEBUG] Loading students for class:${widget.classItem.id}, section:${widget.section.id}',
    );
    context.read<StudentBloc>().add(
          LoadStudentsEvent(
            classId: widget.classItem.id,
            sectionId: widget.section.id,
          ),
        );
  }

  void _loadGrades() {
    debugPrint(
      '>>> [DEBUG] Loading grades for section:${widget.section.id}, subject:${widget.exam.subjectId}',
    );
    context.read<GradeBloc>().add(
          LoadGrades(
            examId: widget.exam.id,
            sectionId: widget.section.id,
            subjectId: widget.exam.subjectId,
          ),
        );
  }

  void _initializeControllers() {
    _scoreControllers = _students
        .map(
          (student) =>
              TextEditingController(text: student['score']?.toString() ?? ''),
        )
        .toList();
    _focusNodes = List.generate(_students.length, (index) => FocusNode());
  }

  bool _areAllScoresEntered() {
    return _students.every((student) => student['score'].toString().isNotEmpty);
  }

  void _handleStudentStateChange(BuildContext context, StudentState state) {
    if (state is StudentError) {
            CustomSnackBar.showError(context: context, message: state.message);

      // GradeUtils.showErrorSnackBar(context, state.message);
    } else if (state is StudentLoaded) {
      debugPrint('[UI] Students loaded: ${state.students.length}');
      setState(() {
        _students.clear();
        _students.addAll(state.students.map((student) {
          return {
            'id': student.id.toString(),
            'name': student.fullName,
            'score': '',
            'attendance_status': 'present',
          };
        }));
        _initializeControllers();
      });
    }
  }

  void _handleGradeStateChange(BuildContext context, GradeState state) {
    debugPrint('[UI] Grade state changed: ${state.runtimeType}');

    if (state is GradeError) {
      CustomSnackBar.showError(context: context, message: state.message);
      // GradeUtils.showErrorSnackBar(context, state.message);
      setState(() => _isSaving = false);
    } else if (state is GradeOperationSuccess) {
      debugPrint('[UI] Grade operation successful: ${state.message}');
            CustomSnackBar.showSuccess(context: context, message: state.message);

      // GradeUtils.showSuccessSnackBar(context, state.message);
      setState(() => _isSaving = false);
      _loadGrades();
    } else if (state is GradesLoaded) {
      debugPrint('[UI] Grades loaded: ${state.grades.length}');
      _updateStudentScores(state.grades);
    } else if (state is GradeLoading) {
      debugPrint('[UI] Grade loading...');
      setState(() => _isSaving = true);
    }
  }

  void _updateStudentScores(List<GradeEntity> grades) {
    setState(() {
      for (final grade in grades) {
        final studentIndex = _students.indexWhere(
          (student) => student['id'] == grade.studentId.toString(),
        );
        if (studentIndex != -1) {
          _students[studentIndex]['score'] = grade.score.toString();
          if (_scoreControllers.length > studentIndex) {
            _scoreControllers[studentIndex].text = grade.score.toString();
          }
        }
      }
      _isSaving = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: '${widget.exam.examType} - ${widget.subject}',
      ),
      body: MultiBlocListener(
        listeners: [
          BlocListener<StudentBloc, StudentState>(
            listener: _handleStudentStateChange,
          ),
          BlocListener<GradeBloc, GradeState>(
            listener: _handleGradeStateChange,
          ),
        ],
        child: _buildMainContent(),
      ),
    );
  }

  Widget _buildMainContent() {
    return Column(
      children: [
        HeaderSection(
          exam: widget.exam,
          subject: widget.subject,
          classItem: widget.classItem,
                    section: widget.section, // أضف هذا السطر

        ),
        // ClassInfoSection(
        //   classItem: widget.classItem,
        //   section: widget.section,
        //   subject: widget.subject,
        // ),
      
        StudentsListHeader(studentsCount: _students.length),
        Expanded(
          child: _students.isEmpty
              ? const Center(child: CircularProgressIndicator())
              : _buildStudentsList(),
        ),
        if (_students.isNotEmpty && !_areAllScoresEntered())
          SaveButton(
            isSaving: _isSaving,
            onPressed: () => GradeOperationsHandler(
              context: context,
              exam: widget.exam,
              students: _students,
              sectionId: widget.section.id,
            ).validateAndSaveAllScores(
              _scoreControllers,
              _focusNodes,
              (isSaving) => setState(() => _isSaving = isSaving),
            ),
          ),
      ],
    );
  }

  Widget _buildStudentsList() {
    return ListView.builder(
      controller: _scrollController,
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.only(bottom: SizeConfig.defualtSize! * 2),
      itemCount: _students.length,
      itemBuilder: (context, index) {
        return StudentListItem(
          student: _students[index],
          index: index,
          exam: widget.exam,
          scoreController: _scoreControllers[index],
          focusNode: _focusNodes[index],
          onDelete: () => _showDeleteConfirmation(_students[index], index),
          onEdit: () => _showEditGradeDialog(_students[index], index),
          onSubmitted: (value) => _handleEnterPressed(index),
        );
      },
    );
  }

  void _showDeleteConfirmation(Map<String, dynamic> student, int index) {
    GradeUtils.showDeleteConfirmationDialog(
      context: context,
      studentName: student['name'],
      onConfirm: () => _deleteStudentGrade(student, index),
    );
  }

  Future<void> _deleteStudentGrade(
    Map<String, dynamic> student,
    int index,
  ) async {
    setState(() => _isSaving = true);
    debugPrint('[UI] Deleting grade for student ${student['id']}');

    try {
      final gradeId = GradeUtils.findStudentGradeId(
        context.read<GradeBloc>().state,
        student['id'],
      );

      if (gradeId != null) {
        context.read<GradeBloc>().add(DeleteGrade(gradeId));
        setState(() {
          _students[index]['score'] = '';
          _scoreControllers[index].text = '';
        });
      } else {
              CustomSnackBar.showError(context: context, message: 'No grade found to delete');

        // GradeUtils.showWarningSnackBar(context, 'No grade found to delete');
      }
    } catch (e) {
      debugPrint('[UI] Error deleting grade: $e');
            CustomSnackBar.showError(context: context, message:  'Error deleting grade: ${e.toString()}')
;
      // GradeUtils.showErrorSnackBar(
      //   context,
      //   'Error deleting grade: ${e.toString()}',
      // );
    } finally {
      setState(() => _isSaving = false);
    }
  }

  void _showEditGradeDialog(Map<String, dynamic> student, int index) {
    GradeUtils.showEditGradeDialog(
      context: context,
      student: student,
      exam: widget.exam,
      currentScore: _scoreControllers[index].text,
      onDelete: () => _showDeleteConfirmation(student, index),
      onSave: (newScore) => _updateStudentGrade(student, newScore, index),
    );
  }

  Future<void> _updateStudentGrade(
    Map<String, dynamic> student,
    double newScore,
    int index,
  ) async {
    setState(() => _isSaving = true);
    debugPrint('[UI] Updating grade for student ${student['id']} to $newScore');

    try {
      final gradeId = GradeUtils.findStudentGradeId(
        context.read<GradeBloc>().state,
        student['id'],
      );

      if (gradeId != null) {
        context.read<GradeBloc>().add(
              UpdateGrade(
                gradeId: gradeId,
                studentId: int.parse(student['id']),
                examId: widget.exam.id,
                score: newScore,
              ),
            );
      } else {
        context.read<GradeBloc>().add(
              AddGrade(
                studentId: int.parse(student['id']),
                examId: widget.exam.id,
                score: newScore,
              ),
            );
      }

      setState(() {
        _students[index]['score'] = newScore.toString();
        _scoreControllers[index].text = newScore.toString();
      });
    } catch (e) {
      debugPrint('[UI] Error updating grade: $e');
            CustomSnackBar.showError(context: context, message:  'Error updating grade: ${e.toString()}');

      // GradeUtils.showErrorSnackBar(
      //   context,
      //   'Error updating grade: ${e.toString()}',
      // );
    } finally {
      setState(() => _isSaving = false);
    }
  }

  void _handleEnterPressed(int currentIndex) {
    final scoreText = _scoreControllers[currentIndex].text;
    if (scoreText.isNotEmpty) {
      final score = double.tryParse(scoreText);
      if (score == null || score < 0 || score > widget.exam.totalMarks) {
              CustomSnackBar.showError(context: context, message:  'Please enter valid grade (0-${widget.exam.totalMarks})');

        // GradeUtils.showErrorSnackBar(
        //   context,
        //   'Please enter valid grade (0-${widget.exam.totalMarks})',
        // );
        _focusNodes[currentIndex].requestFocus();
        return;
      }
    }

    setState(() {
      _students[currentIndex]['score'] = scoreText;
    });

    if (currentIndex < _students.length - 1) {
      FocusScope.of(context).requestFocus(_focusNodes[currentIndex + 1]);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _scrollController.animateTo(
          (currentIndex + 1) * 70.0,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      });
    } else {
      FocusScope.of(context).unfocus();
    }
  }
}