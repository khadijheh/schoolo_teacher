import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:schoolo_teacher/features/Announcement/data/model/announcement_model.dart';
import 'package:schoolo_teacher/features/Announcement/domain/usecase/get_announcements_usecase.dart';

part 'announcement_event.dart';
part 'announcement_state.dart';

class AnnouncementBloc extends Bloc<AnnouncementEvent, AnnouncementState> {
  final GetAnnouncementsUseCase getAnnouncements;

  AnnouncementBloc({required this.getAnnouncements}) : super(AnnouncementInitial()) {
    on<LoadAnnouncementsEvent>(_onLoadAnnouncements);
  }
Future<void> _onLoadAnnouncements(
  LoadAnnouncementsEvent event,
  Emitter<AnnouncementState> emit,
) async {
  debugPrint('AnnouncementBloc: 1. Loading announcements started...');
  emit(AnnouncementLoading());
  debugPrint('AnnouncementBloc: 2. State changed to AnnouncementLoading');
  
  final result = await getAnnouncements();
  debugPrint('AnnouncementBloc: 3. Got result from use case');
  
  result.fold(
    (failure) {
      debugPrint('AnnouncementBloc Error: 4. ${failure.message}');
      emit(AnnouncementError(message: failure.message));
      debugPrint('AnnouncementBloc: 5. State changed to AnnouncementError');
    },
    (announcements) {
      debugPrint('AnnouncementBloc: 4. Loaded ${announcements.length} announcements');
      emit(AnnouncementLoaded(announcements: announcements));
      debugPrint('AnnouncementBloc: 5. State changed to AnnouncementLoaded');
    },
  );
}}