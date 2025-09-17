import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:schoolo_teacher/features/subject/data/models/section_model.dart';
import 'package:schoolo_teacher/features/subject/domain/repo/section_repository.dart';

part 'section_event.dart';
part 'section_state.dart';

class SectionBloc extends Bloc<SectionEvent, SectionState> {
  final SectionRepository repository;

  SectionBloc({required this.repository}) : super(SectionInitial()) {
    on<LoadSectionsEvent>(_onLoadSections);
  }

  Future<void> _onLoadSections(
    LoadSectionsEvent event,
    Emitter<SectionState> emit,
  ) async {
    emit(SectionLoading());
    try {
      final sections = await repository.getSectionsByClass(event.classId);
      emit(SectionLoaded(sections: sections));
    } catch (e) {
      emit(SectionError(message: e.toString()));
    }
  }
}