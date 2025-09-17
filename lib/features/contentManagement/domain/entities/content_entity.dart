import 'package:equatable/equatable.dart';
import 'package:schoolo_teacher/features/contentManagement/domain/entities/attachment_entity.dart';

class ContentEntity extends Equatable {
  final int id;
  final int subjectId;
  final int? teacherId;
  final int sectionId;
  final int classId;
  final String title;
  final String? description;
  final String type;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final String? subjectName;
  final String? teacherName;
  final String? className;
  final String? sectionName;
  final String? academicYearName;
  final String? academicTermName;
  final List<AttachmentEntity> attachments;

  const ContentEntity({
    required this.id,
    required this.subjectId,
    required this.teacherId,
    required this.sectionId,
    required this.classId,
    required this.title,
     this.description,
    required this.type,
    required this.createdAt,
    this.updatedAt,
    this.subjectName,
    this.teacherName,
    this.className,
    this.sectionName,
    this.academicYearName,
    this.academicTermName,
    required this.attachments,
  });

  @override
  List<Object?> get props => [
    id,
    subjectId,
    teacherId,
    sectionId,
    classId,
    title,
    description,
    type,
    createdAt,
    updatedAt,
    subjectName,
    teacherName,
    className,
    sectionName,
    academicYearName,
    academicTermName,
    attachments,
  ];
}
