part of 'exam_bloc.dart';

enum ExamStatus { initial, loading, success, failure }

class ExamState extends Equatable {
  final ExamStatus status;
  final List<ExamModel> exams;
  final String? errorMessage;
final int? currentSubjectId;
final int? currentClassId;
final int? currentSectionId;
final String? currentStreamType;
  const ExamState({
    this.currentClassId,
    this.currentSectionId,
    this.currentStreamType,
    this.currentSubjectId,
    this.status = ExamStatus.initial,
    this.exams = const [],
    this.errorMessage,
  });

  ExamState copyWith({
    ExamStatus? status,
    List<ExamModel>? exams,
    String? errorMessage,
  }) {
    return ExamState(
      status: status ?? this.status,
      exams: exams ?? this.exams,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, exams, errorMessage];
}