import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:schoolo_teacher/features/exam/data/model/exam_model.dart';
import 'package:schoolo_teacher/features/exam/domain/repo/exam_repository.dart';
part 'exam_event.dart';
part 'exam_state.dart';

class ExamBloc extends Bloc<ExamEvent, ExamState> {
  final ExamRepository examRepository;

  ExamBloc({required this.examRepository}) : super(const ExamState()) {
    on<LoadExams>(_onLoadExams);
        on<MarkExamAsConducted>(_onMarkExamAsConducted);

  }

  Future<void> _onLoadExams(LoadExams event, Emitter<ExamState> emit) async {
    debugPrint(
      'ExamBloc: Loading exams for subject ${event.subjectId} and class }',
    );
    emit(state.copyWith(status: ExamStatus.loading));

    final result = await examRepository.getExamsBySubjectAndClass(
      subjectId: event.subjectId,
      classId: event.classId,
      sectionId: event.sectionId

    );

    result.fold(
      (failure) {
        debugPrint('ExamBloc: Error loading exams: $failure');
        emit(
          state.copyWith(
            status: ExamStatus.failure,
            errorMessage: failure.toString(),
          ),
        );
      },
      (exams) {
        debugPrint('ExamBloc: Successfully loaded ${exams.length} exams');
        emit(state.copyWith(status: ExamStatus.success, exams: exams));
      },
    );
  }
  
  Future<void> _onMarkExamAsConducted(
    MarkExamAsConducted event,
    Emitter<ExamState> emit,
  ) async {
    final result = await examRepository.markExamAsConducted(event.examId);

    result.fold(
      (failure) {
        emit(state.copyWith(
          status: ExamStatus.failure,
          errorMessage: failure.toString(),
        ));
      },
      (_) {
        // After marking as conducted, reload the exams
        add(LoadExams(
          subjectId: state.currentSubjectId ?? 0,
          classId: state.currentClassId ?? 0,
          sectionId: state.currentSectionId,
        ));
            emit(state.copyWith(status: ExamStatus.loading));

      },
    );
  }
}
