import 'package:schoolo_teacher/features/contentManagement/data/models/content_attachment_model.dart';
import 'package:schoolo_teacher/features/contentManagement/data/models/content_model.dart';
import 'package:schoolo_teacher/features/contentManagement/domain/entities/attachment_entity.dart';
import 'package:schoolo_teacher/features/contentManagement/domain/entities/content_entity.dart';

extension ContentModelToEntity on ContentModel {
  ContentEntity toEntity() {
    return ContentEntity(
      id: id,
      subjectId: subjectId,
      teacherId: teacherId,
      sectionId: sectionId,
      classId: classId,
      title: title,
      description: description,
      // ignore: unnecessary_type_check
      type: type is Enum
          ? type.name.toLowerCase()
          : type.toString().toLowerCase(),
      createdAt: createdAt,
      updatedAt: updatedAt,
      subjectName: subjectName,
      teacherName: teacherName,
      className: className,
      sectionName: sectionName,
      academicYearName: academicYearName,
      academicTermName: academicTermName,
      attachments: attachments.map((a) => a.toEntity()).toList(),
    );
  }
}

extension AttachmentModelToEntity on AttachmentModel {
  AttachmentEntity toEntity() {
    return AttachmentEntity(
      id: id,
      fileUrl: file,
      fileName: fileName,
      fileSize: fileSize ?? 0,
      description: description,
      contentId: contentId,
      attachmentType: attachmentType,
      createdAt: createdAt,
    );
  }
}

extension ContentEntityToModel on ContentEntity {
  ContentModel toModel() {
    return ContentModel.fromEntity(this);
  }
}

extension AttachmentEntityToModel on AttachmentEntity {
  AttachmentModel toModel() {
    return AttachmentModel.fromEntity(this);
  }
}
