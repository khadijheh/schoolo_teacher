// features/subject/presentation/bloc/icon_bloc.dart

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:schoolo_teacher/features/subject/domain/use_cases/get_icons_usecase.dart';
import 'package:schoolo_teacher/features/subject/presentation/bloc/icon_event.dart';
import 'package:schoolo_teacher/features/subject/presentation/bloc/icon_state.dart';

class IconBloc extends Bloc<IconEvent, IconState> {
  final GetIconsUseCase getIconsUseCase;
  final GetIconByIdUseCase getIconByIdUseCase;

  IconBloc({
    required this.getIconsUseCase,
    required this.getIconByIdUseCase,
  }) : super(IconInitial()) {
    on<LoadIconsEvent>(_onLoadIcons);
    on<LoadIconByIdEvent>(_onLoadIconById);
  }

  Future<void> _onLoadIcons(
    LoadIconsEvent event,
    Emitter<IconState> emit,
  ) async {
    emit(IconLoading());
    try {
      final icons = await getIconsUseCase();
      emit(IconLoaded(icons: icons));
    } catch (e) {
      emit(IconError(message: e.toString()));
    }
  }

  Future<void> _onLoadIconById(
    LoadIconByIdEvent event,
    Emitter<IconState> emit,
  ) async {
    emit(IconLoading());
    try {
      final icon = await getIconByIdUseCase(event.id);
      emit(IconByIdLoaded(icon: icon));
    } catch (e) {
      emit(IconError(message: e.toString()));
    }
  }
}