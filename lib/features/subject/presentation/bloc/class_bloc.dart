// import 'package:equatable/equatable.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:schoolo_teacher/features/subject/data/models/class_model.dart';
// import 'package:schoolo_teacher/features/subject/domain/use_cases/get_class_level_by_subject_use_case.dart';

// part 'class_event.dart';
// part 'class_state.dart';

// class ClassBloc extends Bloc<ClassEvent, ClassState> {
//   final GetClassesBySubject getClassesBySubject;

//   ClassBloc({required this.getClassesBySubject}) : super(ClassInitial()) {
//     on<LoadClassesEvent>((event, emit) async {
//       debugPrint('ClassBloc: Loading classes for subject ${event.subjectId}');
//       emit(ClassLoading());
//       try {
//         final classes = await getClassesBySubject(event.subjectId);
//         debugPrint('ClassBloc: Loaded ${classes.length} classes');
//         emit(ClassLoaded(classes: classes));
//       } catch (e) {
//         debugPrint('ClassBloc error: $e');
//         emit(ClassError(message: e.toString()));
//       }
//     });
//   }
// }
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:schoolo_teacher/features/subject/data/models/class_model.dart';
import 'package:schoolo_teacher/features/subject/domain/use_cases/get_class_level_by_subject_use_case.dart';

part 'class_event.dart';
part 'class_state.dart';

class ClassBloc extends Bloc<ClassEvent, ClassState> {
  final GetClassesBySubject getClassesBySubject;

  ClassBloc({required this.getClassesBySubject}) : super(ClassInitial()) {
    on<LoadClassesEvent>((event, emit) async {
      debugPrint('ClassBloc: Loading classes for subject ${event.subjectId}');
      emit(ClassLoading());
      try {
        final classes = await getClassesBySubject(event.subjectId);
        debugPrint('ClassBloc: Loaded ${classes.length} classes');
        emit(ClassLoaded(classes: classes));
      } catch (e) {
        debugPrint('ClassBloc error: $e');
        emit(ClassError(message: e.toString()));
      }
    });
  }
}