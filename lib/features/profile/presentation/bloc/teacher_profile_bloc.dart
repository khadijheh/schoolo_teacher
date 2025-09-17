import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:schoolo_teacher/features/auth/data/models/auth_model.dart';
import 'package:schoolo_teacher/features/profile/domain/usecases/complete_profle_use_case.dart';
import 'package:schoolo_teacher/features/profile/domain/usecases/get_teacher_profile_use_case.dart';

part 'teacher_profile_event.dart';
part 'teacher_profile_state.dart';

class TeacherProfileBloc
    extends Bloc<TeacherProfileEvent, TeacherProfileState> {
  final CompleteProfileUseCase completeProfileUseCase;
  final GetTeacherProfileUseCase getTeacherProfileUseCase;
  TeacherProfileBloc({
    required this.completeProfileUseCase,
    required this.getTeacherProfileUseCase,
  }) : super(TeacherProfileInitial()) {
    on<UpdateProfileEvent>(_onUpdateProfile);
    on<LoadTeacherProfileEvent>(_onLoadProfile);
  }
  Future<void> _onLoadProfile(
    LoadTeacherProfileEvent event,
    Emitter<TeacherProfileState> emit,
  ) async {
    emit(TeacherProfileLoading());

    final result = await getTeacherProfileUseCase(event.accessToken);

    result.fold(
      (failure) {
        debugPrint('[Bloc] Profile loaded failed: ${failure.message}');

        emit(TeacherProfileError(failure.message));
      },
      (teacher) {
        debugPrint('[Bloc] Profile loaded successfully: ${teacher.toJson()}');
        emit(TeacherProfileLoaded(teacher));
      },
    );
  }
Future<void> _onUpdateProfile(
  UpdateProfileEvent event,
  Emitter<TeacherProfileState> emit,
) async {
  emit(TeacherProfileLoading());
  try {
    final result = await completeProfileUseCase(event.teacher, event.accessToken);
    result.fold(
      (failure) => emit(TeacherProfileError(failure.message)),
      (updatedTeacher) {
        emit(TeacherProfileUpdated(updatedTeacher));
                add(LoadTeacherProfileEvent(event.accessToken));

      },
    );
  } catch (e) {
    emit(TeacherProfileError('Failed to update profile: ${e.toString()}'));
  }
}
  
  // Future<void> _onUpdateProfile(
  //   UpdateProfileEvent event,
  //   Emitter<TeacherProfileState> emit,
  // ) async {
  //   emit(TeacherProfileLoading());
  //   try {
  //     debugPrint('Original Availability: ${event.teacher.availability}');
  //     final result = await completeProfileUseCase(event.teacher, event.accessToken);
  //     result.fold(
  //       (failure) => emit(TeacherProfileError(failure.message)),
  //       (updatedTeacher) {
  //         debugPrint('Updated Availability: ${updatedTeacher.availability}');
  //         if (updatedTeacher.availability == null || updatedTeacher.availability!.isEmpty) {
  //           // إذا لم يتم تحديث الأيام، احتفظ بالقيم الأصلية
  //           emit(TeacherProfileUpdated(event.teacher.copyWith(
  //             roleinfo: RoleInfo(
  //               address: updatedTeacher.roleinfo?.address ?? event.teacher.roleinfo?.address,
  //               availability: event.teacher.availability,
  //             ),
  //           )));
  //         } else {
  //           emit(TeacherProfileUpdated(updatedTeacher));
  //         }
  //       },
  //     );
  //   } catch (e) {
  //     emit(TeacherProfileError('Failed to update profile: ${e.toString()}'));
  //   }
  // }

}
