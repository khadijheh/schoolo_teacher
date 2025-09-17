// import 'package:schoolo_teacher/features/grade/domain/entity/student_entity.dart';

// class StudentModel {
//   final int id;
//   final String firstName;
//   final String lastName;
//   final String fatherName;
//   final String className;
//   final String sectionName;

//   StudentModel({
//     required this.id,
//     required this.firstName,
//     required this.lastName,
//     required this.fatherName,
//     required this.className,
//     required this.sectionName,
//   });

//   factory StudentModel.fromJson(Map<String, dynamic> json) {
//     return StudentModel(
//       id: json['user_data']['id'],
//       firstName: json['user_data']['first_name'],
//       lastName: json['user_data']['last_name'],
//       fatherName: json['father_name'],
//       className: json['student_class'],
//       sectionName: json['section'],
//     );
//   }

//   String get fullName => '$firstName $lastName';
//   StudentEntity toEntity() {
//     return StudentEntity(
//       id: id,
//       fullName: fullName,
//       fatherName: fatherName,
//       className: className,
//       sectionName: sectionName,
//     );
//   }
// }
// features/student/data/models/student_model.dart
import 'package:schoolo_teacher/features/grade/domain/entity/student_entity.dart';

class StudentModel {
  final int? id;
  final String firstName;
  final String lastName;
  final String? phoneNumber;
  final String fatherName;
  final String gender;
  final String address;
  final String parentPhone;
  final int? studentClass; // قد تكون null
  final String? studentClassID; // قد تكون null
  final String section;
  final String dateOfBirth;
  final String? image;
  final String studentStatus;
  final String registerStatus;

  StudentModel({
    this.id,
    required this.firstName,
    required this.lastName,
    this.phoneNumber,
    required this.fatherName,
    required this.gender,
    required this.address,
    required this.parentPhone,
    this.studentClass,
    this.studentClassID,
    required this.section,
    required this.dateOfBirth,
    this.image,
    required this.studentStatus,
    required this.registerStatus,
  });

  factory StudentModel.fromJson(Map<String, dynamic> json) {
    return StudentModel(
      id: json['id'] as int?,
      firstName: json['first_name'] ?? '',
      lastName: json['last_name'] ?? '',
      phoneNumber: json['phone_number'] as String?,
      fatherName: json['father_name'] ?? '',
      gender: json['gender'] ?? '',
      address: json['address'] ?? '',
      parentPhone: json['parent_phone'] ?? '',
      studentClass: json['student_class'] as int?, // تصحيح للاسم الصحيح
      studentClassID: json['class_name'] as String?, // استخدام class_name بدلاً من student_class
      section: json['section_name'] ?? '', // استخدام section_name بدلاً من section
      dateOfBirth: json['date_of_birth'] ?? '',
      image: json['image'] as String?,
      studentStatus: json['student_status'] ?? '',
      registerStatus: json['register_status'] ?? '',
    );
  }

  String get fullName => '$firstName $lastName';
  
  StudentEntity toEntity() {
    return StudentEntity(
      id: id ?? 0,
      fullName: fullName,
      fatherName: fatherName,
      className: studentClassID ?? studentClass?.toString() ?? '', 
      sectionName: section,
    );
  }
}