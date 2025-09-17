
class ApiConfig {
  static const String baseUrl = 'http://10.0.2.2:8000/api';
  // static const String baseUrl = 'https://7f19b1eaa4b9.ngrok-free.app/api';

  static const String refreshTokenUrl = '/accounts/token/refresh/';

  // Authentication
  static const String login = '$baseUrl/accounts/teacher-login/';
  static const String sendOtp = '$baseUrl/accounts/send-otp/';
  static const String verifyOtp = '$baseUrl/accounts/verify-otp/';
  static const String setPassword = '$baseUrl/accounts/set-password/';
  static const String logout = '$baseUrl/accounts/logout/';
  static const String registerTeacher = '$baseUrl/accounts/get-info/';
  static const String teacherProfile = '$baseUrl/teachers/teacher-profile/';
  static const String exam = '$baseUrl/exams/';

  // Content Management
  static const String contents = '$baseUrl/contents/';
  static const String subjectContent = '${contents}subject-content/';
  static const String contentAttachments = '${contents}content-attachments/';
  // static const String sections = '${contents}sections/';
    static const String icon = 'http://10.0.2.2:8000/subject/subject_files/icons/';


  static const String subjectContentAttachments =
      '${contents}subject_content_attachments/';
  // Subjects & Classes
  static const String teacherSubjects = '$baseUrl/subject/subjects/';
  // static const String classLevels = '$baseUrl/class/classes/';
  static const String classLevels =
      '$baseUrl/subject/teacher/taught-items/classes/';
  static const String sections =
      '$baseUrl/subject/teacher/taught-items/sections/';

  //announcement
  static const String allAnnouncement =
      '$baseUrl/communication/news-activities/';

  // Helper methods
  static String buildUrl(String endpoint) {
    return endpoint.replaceAll(RegExp(r'(?<!:)/+'), '/');
  }

  static const String allStudents = '$baseUrl/students/students-list/';
  static const String grade = '$baseUrl/grades/';
  static const String schedule = '$baseUrl/schedules/';
  static const String schedulelist = '$baseUrl/schedules/list/';
}

class AppConstants {
  static const String tokenKey = 'auth_token';
  static const String userTypeKey = 'user_type';
  static const String userIdKey = 'user_id';
  static const String refreshTokenKey = 'refresh_token';

  // Content types
  static const String contentTypeImage = 'image';
  static const String contentTypeVideo = 'video';
  static const String contentTypePdf = 'pdf';
  static const String contentTypeDocument = 'document';
  static const String contentTypeOther = 'other';
}
