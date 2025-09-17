import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:schoolo_teacher/core/network/dio_client.dart';
import 'package:schoolo_teacher/features/subject/data/datasource/subject_remote_data_source.dart';
import 'package:schoolo_teacher/features/subject/data/repo/subject_repository_impl.dart';
import 'package:schoolo_teacher/features/subject/domain/use_cases/get_teacher_subject_use_case.dart';
import 'package:schoolo_teacher/features/subject/presentation/bloc/subject_bloc.dart';
import 'package:schoolo_teacher/features/subject/presentation/bloc/subject_event.dart';
import 'package:schoolo_teacher/features/subject/presentation/widgets/subject_body.dart';

class SubjectView extends StatelessWidget {
  const SubjectView({super.key});

  @override
  Widget build(BuildContext context) {
    // final authLocalDataSource = context.read<AuthLocalDataSource>();
    final dioClient = DioClient();

    return Scaffold(
      body: BlocProvider(
        create: (context) {
          debugPrint('Creating SubjectBloc instance');
          try {
            final bloc = SubjectBloc(
              getTeacherSubjects: GetTeacherSubjects(
                SubjectRepositoryImpl(
                  remoteDataSource: SubjectRemoteDataSourceImpl(
                    dioClient: dioClient,
                  ),
                ),
              ),
            );
            bloc.add(LoadSubjectsEvent());
            return bloc;
          } catch (e, stackTrace) {
            debugPrint('Error creating SubjectBloc: $e');
            debugPrint(stackTrace.toString());
            rethrow;
          }
        },
        child:  SubjectBody(),
      ),
    );
  }
}