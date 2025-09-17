import 'package:schoolo_teacher/features/subject/data/models/subject_model.dart';

abstract class SubjectEvent {}

class LoadSubjectsEvent extends SubjectEvent {}

class SubjectsLoadedEvent extends SubjectEvent {
  final List<SubjectModel> subjects;

  SubjectsLoadedEvent(this.subjects);
}

class SubjectErrorEvent extends SubjectEvent {
  final String message;

  SubjectErrorEvent(this.message);
}