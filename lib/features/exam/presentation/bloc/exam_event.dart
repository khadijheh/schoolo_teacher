part of 'exam_bloc.dart';

abstract class ExamEvent extends Equatable {
  const ExamEvent();

  @override
  List<Object> get props => [];
}
class MarkExamAsConducted extends ExamEvent {
  final int examId;

  const MarkExamAsConducted({required this.examId});

  @override
  List<Object> get props => [examId];
}
class LoadExams extends ExamEvent {
  final int subjectId;
  final int classId;
    final int? sectionId;

  const LoadExams({required this.subjectId,required this. classId,
    this. sectionId,
    } );

  @override
  List<Object> get props => [subjectId, ];
}