import 'package:easy_localization/easy_localization.dart';

enum ExamFilterType {
  all,
  finalExam,
  midterm,
  quiz,
}

extension ExamFilterTypeExtension on ExamFilterType {
  String get displayName {
    switch (this) {
      case ExamFilterType.all:
        return 'all'.tr();
      case ExamFilterType.finalExam:
        return 'final_exam'.tr();
      case ExamFilterType.midterm:
        return 'midterm'.tr();
      case ExamFilterType.quiz:
        return 'quiz'.tr();
     
    }
  }

  String get examTypeValue {
    switch (this) {
      case ExamFilterType.all:
        return 'all'.tr();
      case ExamFilterType.finalExam:
        return 'final'.tr();
      case ExamFilterType.midterm:
        return 'midterm'.tr();
      case ExamFilterType.quiz:
        return 'quiz'.tr();
     
    }
  }
}

class ExamFilter {
  final ExamFilterType filterType;
  final String displayName;
  final bool isSelected;

  ExamFilter({
    required this.filterType,
    required this.displayName,
    required this.isSelected,
  });

  ExamFilter copyWith({bool? isSelected}) {
    return ExamFilter(
      filterType: filterType,
      displayName: displayName,
      isSelected: isSelected ?? this.isSelected,
    );
  }
}