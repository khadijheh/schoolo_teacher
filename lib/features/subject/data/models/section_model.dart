
// class SectionModel {
//   final int id;
//   final String name; // غير قابل لـ null (يأتي دائماً بقيمة من الAPI)
//   final String streamType; // غير قابل لـ null
//   final int capacity; // غير قابل لـ null
//   final bool isActive; // غير قابل لـ null
//   final DateTime? activationDate; // nullable
//   final DateTime? deactivationDate; // nullable
//   final String academicYearName; // غير قابل لـ null
//   final String className; // غير قابل لـ null
//   final int classId; // غير قابل لـ null
//     final int studentsCount; 


//   SectionModel( {
//     required this.studentsCount,
//     required this.id,
//     required this.name,
//     required this.streamType,
//     required this.capacity,
//     required this.isActive,
//     this.activationDate, // nullable
//     this.deactivationDate, // nullable
//     required this.academicYearName,
//     required this.className,
//     required this.classId,
//   });

//   factory SectionModel.fromJson(Map<String, dynamic> json) {
//     return SectionModel(
//             studentsCount: json['students_count'] as int,

//       id: json['id'] as int,
//       name: json['name'] as String,
//       streamType: json['stream_type'] as String,
//       capacity: json['capacity'] as int,
//       isActive: json['is_active'] as bool,
//       activationDate: json['activation_date'] != null 
//           ? DateTime.parse(json['activation_date'] as String) 
//           : null,
//       deactivationDate: json['deactivation_date'] != null 
//           ? DateTime.parse(json['deactivation_date'] as String) 
//           : null,
//       academicYearName: json['academic_year_name'] as String,
//       className: json['class_name'] as String,
//       classId: json['class_id'] as int,
//     );
//   }
// }
// section_model.dart
class SectionModel {
  final int id;
  final String name;
  final String streamType;
  final int capacity;
  final int studentsCount;
  final int classId;
  final String className;
  final bool isActive; // ستحتاج لتعيين قيمة افتراضية
  final DateTime? activationDate;
  final DateTime? deactivationDate;
  final String academicYearName; // ستحتاج لتعيين قيمة افتراضية

  SectionModel({
    required this.id,
    required this.name,
    required this.streamType,
    required this.capacity,
    required this.studentsCount,
    required this.classId,
    required this.className,
    this.isActive = true, // قيمة افتراضية
    this.activationDate,
    this.deactivationDate,
    this.academicYearName = '2023-2024', // قيمة افتراضية
  });

  factory SectionModel.fromJson(Map<String, dynamic> json) {
    return SectionModel(
      id: json['id'] as int,
      name: json['name'] as String,
      streamType: json['stream_type'] as String,
      capacity: json['capacity'] as int,
      studentsCount: json['students_count'] as int,
      classId: json['class_id'] as int,
      className: json['class_name'] as String,
      // الحقول التالية غير موجودة في الـ API، نستخدم قيم افتراضية
      isActive: true,
      academicYearName: '2023-2024',
    );
  }
}