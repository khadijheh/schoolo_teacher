// content_event.dart
part of 'content_bloc.dart';

abstract class ContentEvent extends Equatable {
  const ContentEvent();
}

class LoadSectionContentsEvent extends ContentEvent {
  final int sectionId;
  final int classId;
  final int subjectId;

  const LoadSectionContentsEvent({
    required this.sectionId,
    required this.classId,
    required this.subjectId,
  });

  @override
  List<Object> get props => [sectionId, classId, subjectId];
}

class AddContentEvent extends ContentEvent {
  final int subjectId;
  final int? teacherId;
  final int sectionId;
  final int classId;
  final String title;
  final String? description;
  final List<File> files;

  const AddContentEvent({
    required this.subjectId,
     this.teacherId,
    required this.sectionId,
    required this.classId,
    required this.title,
    this.description,
    required this.files,
  });

  @override
  List<Object?> get props => [
        subjectId,
        teacherId,
        sectionId,
        classId,
        title,
        description,
        files,
      ];
}

class UpdateContentEvent extends ContentEvent {
  final int contentId;
  final int sectionId;
  final int classId;
  final int subjectId;
  final String title;
  final String? description;
  final List<File>? newFiles;
  final List<int>? filesToDelete;

  const UpdateContentEvent({
    required this.contentId,
    required this.sectionId,
    required this.classId,
    required this.subjectId,
    required this.title,
    this.description,
    this.newFiles,
    this.filesToDelete,
  });

  @override
  List<Object?> get props => [
        contentId,
        sectionId,
        classId,
        subjectId,
        title,
        description,
        newFiles,
        filesToDelete,
      ];
}
class LoadContentDetailEvent extends ContentEvent {
  final int contentId;

  const LoadContentDetailEvent(this.contentId);

  @override
  List<Object> get props => [contentId];
}
class DeleteContentEvent extends ContentEvent {
  final int contentId;
  final int sectionId;
  final int classId;
  final int subjectId;

  const DeleteContentEvent({
    required this.contentId,
    required this.sectionId,
    required this.classId,
    required this.subjectId,
  });

  @override
  List<Object> get props => [contentId, sectionId, classId, subjectId];
}