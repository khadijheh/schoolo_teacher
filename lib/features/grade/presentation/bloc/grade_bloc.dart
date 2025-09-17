import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:schoolo_teacher/features/grade/domain/usecases/get_grades_usecase.dart';
import 'package:schoolo_teacher/features/grade/presentation/bloc/grade_event.dart';
import 'package:schoolo_teacher/features/grade/presentation/bloc/grade_state.dart';

class GradeBloc extends Bloc<GradeEvent, GradeState> {
  final GetGradesUseCase getGrades;
  final AddGradeUseCase addGrade;
  final AddSectionGradesUseCase addSectionGrades;
  final UpdateGradeUseCase updateGrade;
  final DeleteGradeUseCase deleteGrade;

  GradeBloc({
    required this.getGrades,
    required this.addGrade,
    required this.addSectionGrades,
    required this.updateGrade,
    required this.deleteGrade,
  }) : super(GradeInitial()) {
    on<LoadGrades>(_onLoadGrades);
    on<AddGrade>(_onAddGrade);
    on<AddSectionGrades>(_onAddSectionGrades);
    on<UpdateGrade>(_onUpdateGrade);
    on<DeleteGrade>(_onDeleteGrade);
  }

  Future<void> _onLoadGrades(LoadGrades event, Emitter<GradeState> emit) async {
    debugPrint(
      '[BLoC] Loading grades for section:${event.sectionId}, subject:${event.subjectId},',
    );
    emit(GradeLoading());
    try {
      final grades = await getGrades(
        examId:event.examId ,
        sectionId: event.sectionId,
        subjectId: event.subjectId,
      );
      debugPrint('[BLoC] Grades loaded successfully: ${grades.length} grades');
      emit(GradesLoaded(grades));
    } catch (e) {
      debugPrint('[BLoC] Error loading grades: $e');
      emit(GradeError(e.toString()));
    }
  }

  Future<void> _onAddGrade(AddGrade event, Emitter<GradeState> emit) async {
    debugPrint(
      '[BLoC] Adding grade for student:${event.studentId}, exam:${event.examId}, score:${event.score}',
    );
    emit(GradeLoading());
    try {
      await addGrade(
        studentId: event.studentId,
        examId: event.examId,
        score: event.score,
      );
      debugPrint('[BLoC] Grade added successfully');
      emit(GradeOperationSuccess('Grade added successfully'));
    } catch (e) {
      debugPrint('[BLoC] Error adding grade: $e');
      emit(GradeError(e.toString()));
    }
  }

  Future<void> _onAddSectionGrades(
    AddSectionGrades event,
    Emitter<GradeState> emit,
  ) async {
    debugPrint(
      '[BLoC] Adding section grades for exam:${event.examId}, section:${event.sectionId}, ${event.grades.length} grades',
    );
    emit(GradeLoading());
    try {
      await addSectionGrades(
        examId: event.examId,
        sectionId: event.sectionId,
        grades: event.grades,
      );
      debugPrint('[BLoC] Section grades added successfully');
      emit(GradeOperationSuccess('Grades added successfully'));
    } catch (e) {
      debugPrint('[BLoC] Error adding section grades: $e');
      emit(GradeError(e.toString()));
    }
  }

  Future<void> _onUpdateGrade(
    UpdateGrade event,
    Emitter<GradeState> emit,
  ) async {
       debugPrint('[BLoC] Updating grade:${event.gradeId} with student:${event.studentId}, exam:${event.examId}, score:${event.score}');

    emit(GradeLoading());
    try {
      await updateGrade(
        gradeId: event.gradeId,
        score: event.score,
        examId: event.examId,
        studentId: event.studentId,
      );
      debugPrint('[BLoC] Grade updated successfully');
      emit(GradeOperationSuccess('Grade updated successfully'));
    } catch (e) {
      debugPrint('[BLoC] Error updating grade: $e');
      emit(GradeError(e.toString()));
    }
  }

  Future<void> _onDeleteGrade(
    DeleteGrade event,
    Emitter<GradeState> emit,
  ) async {
    debugPrint('[BLoC] Deleting grade:${event.gradeId}');
    emit(GradeLoading());
    try {
      await deleteGrade(event.gradeId);
      debugPrint('[BLoC] Grade deleted successfully');
      emit(GradeOperationSuccess('Grade deleted successfully'));
    } catch (e) {
      debugPrint('[BLoC] Error deleting grade: $e');
      emit(GradeError(e.toString()));
    }
  }
}
