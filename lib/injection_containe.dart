import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:schoolo_teacher/features/Announcement/data/datasourse/announcement_remote_data_source.dart';
import 'package:schoolo_teacher/features/Announcement/data/repo/announcement_repository_impl.dart';
import 'package:schoolo_teacher/features/Announcement/domain/repo/announcement_repository.dart';
import 'package:schoolo_teacher/features/Announcement/domain/usecase/get_announcements_usecase.dart';
import 'package:schoolo_teacher/features/Announcement/presentation/bloc/announcement_bloc.dart';
import 'package:schoolo_teacher/features/auth/data/datasource/auth_api_service.dart';
import 'package:schoolo_teacher/features/auth/data/datasource/auth_local_datasource.dart';
import 'package:schoolo_teacher/features/auth/data/repository/auth_repo_impl.dart';
import 'package:schoolo_teacher/features/auth/domain/repositories/auth_repo.dart';
import 'package:schoolo_teacher/features/auth/domain/usecases/logout_case.dart';
import 'package:schoolo_teacher/features/auth/domain/usecases/reset_password_usecase.dart';
import 'package:schoolo_teacher/features/auth/domain/usecases/send_otp_usecase.dart';
import 'package:schoolo_teacher/features/auth/domain/usecases/verify_otp_usecase.dart';
import 'package:schoolo_teacher/features/contentManagement/data/datasource/attachment_remote_data_source.dart';
import 'package:schoolo_teacher/features/contentManagement/data/datasource/content_remote_data_source.dart';
import 'package:schoolo_teacher/features/contentManagement/data/repo/attachment_repository_impl.dart';
import 'package:schoolo_teacher/features/contentManagement/data/repo/content_repository_impl.dart';
import 'package:schoolo_teacher/features/contentManagement/domain/repo/attachment_repository.dart';
import 'package:schoolo_teacher/features/contentManagement/domain/repo/content_repository.dart';
import 'package:schoolo_teacher/features/contentManagement/domain/usecases/attachment_usecases.dart';
import 'package:schoolo_teacher/features/contentManagement/domain/usecases/content_usecases.dart';
import 'package:schoolo_teacher/features/contentManagement/presentation/bloc/attachment_bloc.dart';
import 'package:schoolo_teacher/features/contentManagement/presentation/bloc/content_bloc.dart';
import 'package:schoolo_teacher/features/exam/data/datasource/exam_remote_data_source.dart';
import 'package:schoolo_teacher/features/exam/data/repo/exam_repository_impl.dart';
import 'package:schoolo_teacher/features/exam/domain/repo/exam_repository.dart';
import 'package:schoolo_teacher/features/exam/presentation/bloc/exam_bloc.dart';
import 'package:schoolo_teacher/features/grade/data/datasourc/grade_remote_data_source.dart';
import 'package:schoolo_teacher/features/grade/data/repo/grade_repository_impl.dart';
import 'package:schoolo_teacher/features/grade/domain/repo/grade_repository.dart';
import 'package:schoolo_teacher/features/grade/domain/usecases/get_grades_usecase.dart';
import 'package:schoolo_teacher/features/grade/presentation/bloc/grade_bloc.dart';
import 'package:schoolo_teacher/features/profile/data/datasource/teacher_profile_remote_datasource.dart';
import 'package:schoolo_teacher/features/profile/data/repo/teacher_profile_repository_impl.dart';
import 'package:schoolo_teacher/features/profile/domain/repo/TeacherRepository.dart';
import 'package:schoolo_teacher/features/profile/domain/usecases/complete_profle_use_case.dart';
import 'package:schoolo_teacher/features/profile/domain/usecases/get_teacher_profile_use_case.dart';
import 'package:schoolo_teacher/features/profile/presentation/bloc/teacher_profile_bloc.dart';
import 'package:schoolo_teacher/features/schedule/data/datasource/schedule_remote_data_source.dart';
import 'package:schoolo_teacher/features/schedule/data/repo/schedule_repository_impl.dart';
import 'package:schoolo_teacher/features/schedule/domain/repo/schedule_repository.dart';
import 'package:schoolo_teacher/features/schedule/domain/usecases/get_schedule_details.dart';
import 'package:schoolo_teacher/features/schedule/domain/usecases/get_teacher_schedule.dart';
import 'package:schoolo_teacher/features/schedule/presentation/bloc/schedule_bloc.dart';
import 'package:schoolo_teacher/features/subject/data/datasource/section_remote_data_source.dart';
import 'package:schoolo_teacher/features/subject/data/datasource/student_remote_data_source.dart';
import 'package:schoolo_teacher/features/subject/data/datasource/subject_remote_data_source.dart';
import 'package:schoolo_teacher/features/subject/data/repo/section_repository_imp.dart';
import 'package:schoolo_teacher/features/subject/data/repo/student_repository_imp.dart';
import 'package:schoolo_teacher/features/subject/data/repo/subject_repository_impl.dart';
import 'package:schoolo_teacher/features/subject/domain/repo/section_repository.dart';
import 'package:schoolo_teacher/features/subject/domain/repo/student_repository.dart';
import 'package:schoolo_teacher/features/subject/domain/repo/subject_repository.dart';
import 'package:schoolo_teacher/features/subject/domain/use_cases/get_teacher_subject_use_case.dart';
import 'package:schoolo_teacher/features/subject/presentation/bloc/section_bloc.dart';
import 'package:schoolo_teacher/features/subject/presentation/bloc/student_bloc.dart';
import 'package:schoolo_teacher/features/subject/presentation/bloc/subject_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:schoolo_teacher/core/network/dio_client.dart';
import 'package:schoolo_teacher/features/auth/domain/usecases/login_usecase.dart';
import 'package:schoolo_teacher/features/auth/presentation/bloc/auth_bloc.dart';

final getIt = GetIt.instance;

Future<void> init() async {
  // External
  final sharedPreferences = await SharedPreferences.getInstance();
  getIt.registerLazySingleton(() => sharedPreferences);

  // Dio & DioClient
  getIt.registerLazySingleton(() => Dio());
  getIt.registerLazySingleton(() => DioClient(getIt<Dio>()));
  // ------------------------ Authentication ------------------------
  // Data sources
  getIt.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(dioClient: getIt<DioClient>()),
  );
  getIt.registerLazySingleton<AuthLocalDataSource>(
    () =>
        AuthLocalDataSourceImpl(sharedPreferences: getIt<SharedPreferences>()),
  );

  // Repository
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteDataSource: getIt<AuthRemoteDataSource>(),
      localDataSource: getIt<AuthLocalDataSource>(),
    ),
  );

  // Use cases
  getIt.registerLazySingleton(() => LoginUseCase(getIt<AuthRepository>()));
  getIt.registerLazySingleton(() => SendOtpUseCase(getIt<AuthRepository>()));
  getIt.registerLazySingleton(() => VerifyOtpUseCase(getIt<AuthRepository>()));
  getIt.registerLazySingleton(
    () => ResetPasswordUseCase(getIt<AuthRepository>()),
  );
  getIt.registerLazySingleton(() => LogoutUseCase(getIt<AuthRepository>()));

  // Bloc
  getIt.registerFactory(
    () => AuthBloc(
      loginUseCase: getIt<LoginUseCase>(),
      sendOtpUseCase: getIt<SendOtpUseCase>(),
      verifyOtpUseCase: getIt<VerifyOtpUseCase>(),
      resetPasswordUseCase: getIt<ResetPasswordUseCase>(),

      logoutUseCase: getIt<LogoutUseCase>(),
    ),
  );

  // ------------------------ Teacher Profile ------------------------
  // Data sources
  getIt.registerLazySingleton<ProfileRemoteDataSource>(
    () => ProfileRemoteDataSourceImpl(
      dioClient: getIt<DioClient>(),
      localDataSource: getIt<AuthLocalDataSource>(),
    ),
  );

  // Repository
  getIt.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(
      remoteDataSource: getIt<ProfileRemoteDataSource>(),
      localDataSource: getIt<AuthLocalDataSource>(),
    ),
  );

  // Use cases
  getIt.registerLazySingleton(
    () => GetTeacherProfileUseCase(getIt<ProfileRepository>()),
  );
  getIt.registerLazySingleton(
    () => CompleteProfileUseCase(getIt<ProfileRepository>()),
  );

  // Bloc
  getIt.registerFactory(
    () => TeacherProfileBloc(
      getTeacherProfileUseCase: getIt<GetTeacherProfileUseCase>(),

      completeProfileUseCase: getIt<CompleteProfileUseCase>(),
    ),
  );
  // Content Management

  // Data sources
  getIt.registerLazySingleton<ContentRemoteDataSource>(
    () => ContentRemoteDataSourceImpl(dioClient: getIt<DioClient>()),
  );

  getIt.registerLazySingleton<AttachmentRemoteDataSource>(
    () => AttachmentRemoteDataSourceImpl(dioClient: getIt<DioClient>()),
  );

  // Repositories
  getIt.registerLazySingleton<ContentRepository>(
    () => ContentRepositoryImpl(
      attachmentRemoteDataSource: getIt<AttachmentRemoteDataSource>(),
      remoteDataSource: getIt<ContentRemoteDataSource>(),
    ),
  );

  getIt.registerLazySingleton<AttachmentRepository>(
    () => AttachmentRepositoryImpl(
      remoteDataSource: getIt<AttachmentRemoteDataSource>(),
    ),
  );

  // Use cases
  getIt.registerLazySingleton(
    () => GetSectionContents(getIt<ContentRepository>()),
  );
  getIt.registerLazySingleton(() => CreateContent(getIt<ContentRepository>()));
  getIt.registerLazySingleton(() => UpdateContent(getIt<ContentRepository>()));
  getIt.registerLazySingleton(() => DeleteContent(getIt<ContentRepository>()));

  getIt.registerLazySingleton(
    () => GetContentAttachments(getIt<AttachmentRepository>()),
  );
  getIt.registerLazySingleton(
    () => AddAttachment(getIt<AttachmentRepository>()),
  );
  getIt.registerLazySingleton(
    () => DeleteAttachment(getIt<AttachmentRepository>()),
  );
  // Bloc
  getIt.registerFactory(
    () => ContentBloc(
      getSectionContents: getIt<GetSectionContents>(),
      createContent: getIt<CreateContent>(),
      updateContent: getIt<UpdateContent>(),
      deleteContent: getIt<DeleteContent>(),
    ),
  );
  getIt.registerFactory(
    () => AttachmentBloc(
      getAttachments: getIt<GetContentAttachments>(),
      addAttachment: getIt<AddAttachment>(),
      deleteAttachment: getIt<DeleteAttachment>(),
    ),
  );

  // ------------------------ Subject Management ------------------------
  // Data sources
  getIt.registerLazySingleton<SubjectRemoteDataSource>(
    () => SubjectRemoteDataSourceImpl(dioClient: getIt<DioClient>()),
  );

  // Repository
  getIt.registerLazySingleton<SubjectRepository>(
    () => SubjectRepositoryImpl(
      remoteDataSource: getIt<SubjectRemoteDataSource>(),
    ),
  );

  // Use cases
  getIt.registerLazySingleton(
    () => GetTeacherSubjects(getIt<SubjectRepository>()),
  );

  // Bloc
  getIt.registerFactory(
    () => SubjectBloc(
      getTeacherSubjects: getIt<GetTeacherSubjects>(),
      // iconBloc: getIt<IconBloc>()
    ),
  );
  // Section
  getIt.registerLazySingleton<SectionRemoteDataSource>(
    () => SectionRemoteDataSourceImpl(dioClient: getIt<DioClient>()),
  );

  getIt.registerLazySingleton<SectionRepository>(
    () => SectionRepositoryImpl(
      remoteDataSource: getIt<SectionRemoteDataSource>(),
    ),
  );

  getIt.registerFactory(
    () => SectionBloc(repository: getIt<SectionRepository>()),
  );
  // Announcement Feature
  getIt.registerLazySingleton<AnnouncementRemoteDataSource>(
    () => AnnouncementRemoteDataSourceImpl(
      dioClient: getIt<DioClient>(),
      localDataSource: getIt<AuthLocalDataSource>(),
    ),
  );

  getIt.registerLazySingleton<AnnouncementRepository>(
    () => AnnouncementRepositoryImpl(
      remoteDataSource: getIt<AnnouncementRemoteDataSource>(),
    ),
  );

  getIt.registerLazySingleton(
    () => GetAnnouncementsUseCase(repository: getIt<AnnouncementRepository>()),
  );

  getIt.registerFactory(
    () => AnnouncementBloc(getAnnouncements: getIt<GetAnnouncementsUseCase>()),
  );
  // ------------------------ Exam Feature ------------------------
  // Data sources

  getIt.registerLazySingleton<ExamRemoteDataSource>(
    () => ExamRemoteDataSourceImpl(dioClient: getIt<DioClient>()),
  );

  // Repository
  getIt.registerLazySingleton<ExamRepository>(
    () => ExamRepositoryImpl(remoteDataSource: getIt<ExamRemoteDataSource>()),
  );

  // Bloc
  getIt.registerFactory(
    () => ExamBloc(examRepository: getIt<ExamRepository>()),
  );
  // Grade Feature
  getIt.registerLazySingleton<GradeRemoteDataSource>(
    () => GradeRemoteDataSourceImpl(dioClient: getIt<DioClient>()),
  );

  getIt.registerLazySingleton<GradeRepository>(
    () => GradeRepositoryImpl(remoteDataSource: getIt<GradeRemoteDataSource>()),
  );

  // Use cases

  getIt.registerLazySingleton(() => GetGradesUseCase(getIt<GradeRepository>()));
  getIt.registerLazySingleton(() => AddGradeUseCase(getIt<GradeRepository>()));
  getIt.registerLazySingleton(
    () => AddSectionGradesUseCase(getIt<GradeRepository>()),
  );
  getIt.registerLazySingleton(
    () => UpdateGradeUseCase(getIt<GradeRepository>()),
  );
  getIt.registerLazySingleton(
    () => DeleteGradeUseCase(getIt<GradeRepository>()),
  );

  // Bloc
  getIt.registerFactory(
    () => GradeBloc(
      getGrades: getIt<GetGradesUseCase>(),
      addGrade: getIt<AddGradeUseCase>(),
      addSectionGrades: getIt<AddSectionGradesUseCase>(),
      updateGrade: getIt<UpdateGradeUseCase>(),
      deleteGrade: getIt<DeleteGradeUseCase>(),
    ),
  );
  // Data sources
  getIt.registerLazySingleton<ScheduleRemoteDataSource>(
    () => ScheduleRemoteDataSourceImpl(dioClient: getIt<DioClient>()),
  );

  // Repository
  getIt.registerLazySingleton<ScheduleRepository>(
    () => ScheduleRepositoryImpl(
      remoteDataSource: getIt<ScheduleRemoteDataSource>(),
    ),
  );

  // Use cases
  getIt.registerLazySingleton(
    () => GetTeacherSchedule(repository: getIt<ScheduleRepository>()),
  );
  getIt.registerLazySingleton(
    () => GetScheduleDetails(repository: getIt<ScheduleRepository>()),
  );

  // Bloc
  getIt.registerFactory(
    () => ScheduleBloc(
      getTeacherSchedule: getIt<GetTeacherSchedule>(),
      getScheduleDetails: getIt<GetScheduleDetails>(),
    ),
  ); // ------------------------ Student Feature ------------------------

  // Data sources
  getIt.registerLazySingleton<StudentRemoteDataSource>(
    () => StudentRemoteDataSourceImpl(dioClient: getIt<DioClient>()),
  );

  // Repository
  getIt.registerLazySingleton<StudentRepository>(
    () => StudentRepositoryImpl(
      remoteDataSource: getIt<StudentRemoteDataSource>(),
    ),
  );

  // Bloc
  getIt.registerFactory(
    () => StudentBloc(studentRepository: getIt<StudentRepository>()),
  );

  // // Icon Data Sources
  // getIt.registerLazySingleton<IconRemoteDataSource>(
  //   () => IconRemoteDataSourceImpl(dioClient: getIt<DioClient>()),
  // );

  // getIt.registerLazySingleton<IconLocalDataSource>(
  //   () => IconLocalDataSourceImpl(sharedPreferences: getIt<SharedPreferences>()),
  // );

  // // Icon Repository
  // getIt.registerLazySingleton<IconRepository>(
  //   () => IconRepositoryImpl(
  //     remoteDataSource: getIt<IconRemoteDataSource>(),
  //     localDataSource: getIt<IconLocalDataSource>(),
  //   ),
  // );

  // // Icon Use Cases
  // getIt.registerLazySingleton(() => GetIconsUseCase(getIt<IconRepository>()));
  // getIt.registerLazySingleton(() => GetIconByIdUseCase(getIt<IconRepository>()));

  // // Icon Bloc
  // getIt.registerFactory(() => IconBloc(
  //   getIconsUseCase: getIt<GetIconsUseCase>(),
  //   getIconByIdUseCase: getIt<GetIconByIdUseCase>(),
  // ));

  // // تحديث SubjectBloc ليدعم الأيقونات
  // getIt.registerFactory(
  //   () => SubjectBloc(
  //     getTeacherSubjects: getIt<GetTeacherSubjects>(),
  //     iconBloc: getIt<IconBloc>(), // أضف هذا
  //   ),
  // );
}
