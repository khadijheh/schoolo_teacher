import 'package:equatable/equatable.dart';

class AnnouncementModel extends Equatable {
  final int id;
  final String title;
  final String description;
  final int createdBy;
  final String type;
  final String typeDisplay;
  final String targetAudience;
  final String targetAudienceDisplay;
  final int? targetClass;
  final int? targetSection;
  final int? targetSubject;
  final String academicYearName;
  final String academicTermName;
  final DateTime? activityDate;
  final DateTime createdAt;
  final DateTime updatedAt;

  const AnnouncementModel({
    required this.id,
    required this.title,
    required this.description,
    required this.createdBy,
    required this.type,
    required this.typeDisplay,
    required this.targetAudience,
    required this.targetAudienceDisplay,
    this.targetClass,
    this.targetSection,
    this.targetSubject,
    required this.academicYearName,
    required this.academicTermName,
    this.activityDate,
    required this.createdAt,
    required this.updatedAt,
  });

  factory AnnouncementModel.fromJson(Map<String, dynamic> json) {
    return AnnouncementModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      createdBy: json['created_by'],
      type: json['type'],
      typeDisplay: json['type_display'],
      targetAudience: json['target_audience'],
      targetAudienceDisplay: json['target_audience_display'],
      targetClass: json['target_class'],
      targetSection: json['target_section'],
      targetSubject: json['target_subject'],
      academicYearName: json['academic_year_name'],
      academicTermName: json['academic_term_name'],
      activityDate: json['activity_date'] != null 
          ? DateTime.parse(json['activity_date']) 
          : null,
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        createdBy,
        type,
        typeDisplay,
        targetAudience,
        targetAudienceDisplay,
        targetClass,
        targetSection,
        targetSubject,
        academicYearName,
        academicTermName,
        activityDate,
        createdAt,
        updatedAt,
      ];
}