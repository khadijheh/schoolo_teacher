import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:schoolo_teacher/features/subject/domain/repo/student_repository.dart';
import 'package:schoolo_teacher/features/subject/presentation/bloc/student_event.dart';
import 'package:schoolo_teacher/features/subject/presentation/bloc/student_state.dart';


class StudentBloc extends Bloc<StudentEvent, StudentState> {
  final StudentRepository studentRepository;

  StudentBloc({required this.studentRepository}) : super(StudentInitial()) {
    on<LoadStudentsEvent>(_onLoadStudents);
  }

  Future<void> _onLoadStudents(
    LoadStudentsEvent event,
    Emitter<StudentState> emit,
  ) async {
    emit(StudentLoading());
    try {
      debugPrint('>>> [DEBUG] Loading students for class: ${event.classId}, section: ${event.sectionId}');
      final students = await studentRepository.getStudentsBySection(
        classId: event.classId,
        sectionId: event.sectionId,
      );
      debugPrint('>>> [DEBUG] Loaded ${students.length} students');
      emit(StudentLoaded(students));
    } catch (e) {
      debugPrint('>>> [ERROR] Failed to load students: $e');
      emit(StudentError(e.toString()));
    }
  }
}