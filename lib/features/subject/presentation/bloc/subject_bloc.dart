import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:schoolo_teacher/features/subject/domain/use_cases/get_teacher_subject_use_case.dart';
import 'package:schoolo_teacher/features/subject/presentation/bloc/subject_event.dart';
import 'package:schoolo_teacher/features/subject/presentation/bloc/subject_state.dart';

class SubjectBloc extends Bloc<SubjectEvent, SubjectState> {
  final GetTeacherSubjects getTeacherSubjects;
  

  SubjectBloc({required this.getTeacherSubjects, })
    : super(SubjectInitial()) {
    on<LoadSubjectsEvent>((event, emit) async {
      debugPrint('[SubjectBloc] LoadSubjectsEvent received');
      try {
        emit(SubjectLoading());
        debugPrint('[SubjectBloc] State changed to SubjectLoading');

        final result = await getTeacherSubjects();

        result.fold(
          (failure) {
            debugPrint('[SubjectBloc] Error occurred: ${failure.message}');
            emit(SubjectError(failure.message));
            debugPrint('[SubjectBloc] State changed to SubjectError');
          },
          (subjects) {
            debugPrint(
              '[SubjectBloc] Subjects loaded successfully (count: ${subjects.length})',
            );
            // for (final subject in subjects) {
            //   iconBloc.add(LoadIconByIdEvent(id: subject.iconId));
            // }
            emit(SubjectLoaded(subjects));
            debugPrint('[SubjectBloc] State changed to SubjectLoaded');
          },
        );
      } catch (e, stackTrace) {
        debugPrint('Error in SubjectBloc: $e');
        debugPrint(stackTrace.toString());
        emit(SubjectError('An error occurred'));
      }
    });
  }
}
