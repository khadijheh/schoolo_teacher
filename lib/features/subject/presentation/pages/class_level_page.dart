// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:schoolo_teacher/core/network/dio_client.dart';
// import 'package:schoolo_teacher/features/subject/data/datasource/class_remote_data_source.dart';
// import 'package:schoolo_teacher/features/subject/data/datasource/section_remote_data_source.dart';
// import 'package:schoolo_teacher/features/subject/data/models/subject_model.dart';
// import 'package:schoolo_teacher/features/subject/data/repo/class_repository_imp.dart';
// import 'package:schoolo_teacher/features/subject/data/repo/section_repository_imp.dart';
// import 'package:schoolo_teacher/features/subject/domain/use_cases/get_class_level_by_subject_use_case.dart';
// import 'package:schoolo_teacher/features/subject/presentation/bloc/class_bloc.dart';
// import 'package:schoolo_teacher/features/subject/presentation/bloc/section_bloc.dart';
// import 'package:schoolo_teacher/features/subject/presentation/widgets/class_level_body.dart';

// class ClassLevelPage extends StatelessWidget {
//   final SubjectModel subject;

  
//   const ClassLevelPage({
//     super.key, 
//     required this.subject,
   
//   });

//   @override
//   Widget build(BuildContext context) {
//     // final authLocalDataSource = context.read<AuthLocalDataSource>();
//     final dioClient = DioClient();

//     return MultiBlocProvider(
//       providers: [
//         BlocProvider(
//           create: (context) => ClassBloc(
//             getClassesBySubject: GetClassesBySubject(
//               ClassRepositoryImpl(
//                 remoteDataSource: ClassRemoteDataSourceImpl(
//                   dioClient: dioClient,
//                 ),
//               ),
//             ),
//           )..add(LoadClassesEvent(subjectId: subject.id)),
//         child: BlocProvider(
//           create: (context) => SectionBloc(
//             repository: SectionRepositoryImpl(
//               remoteDataSource: SectionRemoteDataSourceImpl(
//                 dioClient: dioClient,
//               ),
//             ),
//           ),
//         ),)
//       ],
//       child: Scaffold(
//         body: ClassLevelBody(subject: subject, subjectId: subject.id,),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:schoolo_teacher/core/network/dio_client.dart';
import 'package:schoolo_teacher/features/subject/data/datasource/class_remote_data_source.dart';
import 'package:schoolo_teacher/features/subject/data/datasource/section_remote_data_source.dart';
import 'package:schoolo_teacher/features/subject/data/models/subject_model.dart';
import 'package:schoolo_teacher/features/subject/data/repo/class_repository_imp.dart';
import 'package:schoolo_teacher/features/subject/data/repo/section_repository_imp.dart';
import 'package:schoolo_teacher/features/subject/domain/use_cases/get_class_level_by_subject_use_case.dart';
import 'package:schoolo_teacher/features/subject/presentation/bloc/class_bloc.dart';
import 'package:schoolo_teacher/features/subject/presentation/bloc/section_bloc.dart';
import 'package:schoolo_teacher/features/subject/presentation/widgets/class_level_body.dart';

class ClassLevelPage extends StatelessWidget {
  final SubjectModel subject;

  const ClassLevelPage({
    super.key, 
    required this.subject,
  });

  @override
  Widget build(BuildContext context) {
    final dioClient = DioClient();

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => ClassBloc(
            getClassesBySubject: GetClassesBySubject(
              ClassRepositoryImpl(
                remoteDataSource: ClassRemoteDataSourceImpl(
                  dioClient: dioClient,
                ),
              ),
            ),
          )..add(LoadClassesEvent(subjectId: subject.id)),
        ),
        BlocProvider(
          create: (context) => SectionBloc(
            repository: SectionRepositoryImpl(
              remoteDataSource: SectionRemoteDataSourceImpl(
                dioClient: dioClient,
              ),
            ),
          ),
        ),
      ],
      child: Scaffold(
        body: ClassLevelBody(subject: subject, subjectId: subject.id),
      ),
    );
  }
}