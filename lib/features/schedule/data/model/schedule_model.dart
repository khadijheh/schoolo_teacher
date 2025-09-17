// features/schedule/data/models/schedule_model.dart
class ScheduleModel {
  final int id;
  final int subjectId;
  final String subjectName;
  final int sectionId;
  final String sectionName;
  final int teacherId;
  final String teacherName;
  final int dayOfWeek;
  final String dayOfWeekDisplay;
  final int timeSlot;
  final String timeSlotDisplay;
  final String startSlot;
  final String endSlot;
  final int academicYear;
  final String academicYearName;
  final int academicTerm;
  final String academicTermName;

  ScheduleModel({
    required this.id,
    required this.subjectId,
    required this.subjectName,
    required this.sectionId,
    required this.sectionName,
    required this.teacherId,
    required this.teacherName,
    required this.dayOfWeek,
    required this.dayOfWeekDisplay,
    required this.timeSlot,
    required this.timeSlotDisplay,
    required this.startSlot,
    required this.endSlot,
    required this.academicYear,
    required this.academicYearName,
    required this.academicTerm,
    required this.academicTermName,
  });

  factory ScheduleModel.fromJson(Map<String, dynamic> json) {
    return ScheduleModel(
      id: json['id'],
      subjectId: json['subject'],
      subjectName: json['subject_name'],
      sectionId: json['section'],
      sectionName: json['section_name'],
      teacherId: json['teacher'],
      teacherName: json['teacher_name'],
      dayOfWeek: json['day_of_week'],
      dayOfWeekDisplay: json['day_of_week_display'],
      timeSlot: json['time_slot'],
      timeSlotDisplay: json['time_slot_display'],
      startSlot: json['start_slot'],
      endSlot: json['end_slot'],
      academicYear: json['academic_year'],
      academicYearName: json['academic_year_name'],
      academicTerm: json['academic_term'],
      academicTermName: json['academic_term_name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'subject': subjectId,
      'subject_name': subjectName,
      'section': sectionId,
      'section_name': sectionName,
      'teacher': teacherId,
      'teacher_name': teacherName,
      'day_of_week': dayOfWeek,
      'day_of_week_display': dayOfWeekDisplay,
      'time_slot': timeSlot,
      'time_slot_display': timeSlotDisplay,
      'start_slot': startSlot,
      'end_slot': endSlot,
      'academic_year': academicYear,
      'academic_year_name': academicYearName,
      'academic_term': academicTerm,
      'academic_term_name': academicTermName,
    };
  }
}