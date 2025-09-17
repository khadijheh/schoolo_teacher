
// import 'package:easy_localization/easy_localization.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:schoolo_teacher/core/network/dio_client.dart';
// import 'package:schoolo_teacher/core/utils/size_config.dart';
// import 'package:schoolo_teacher/core/widgets/custom_app_bar.dart';
// import 'package:schoolo_teacher/features/subject/data/datasource/section_remote_data_source.dart';
// import 'package:schoolo_teacher/features/subject/data/models/class_model.dart';
// import 'package:schoolo_teacher/features/subject/data/models/subject_model.dart';
// import 'package:schoolo_teacher/features/subject/data/repo/section_repository_imp.dart';
// import 'package:schoolo_teacher/features/subject/presentation/bloc/class_bloc.dart';
// import 'package:schoolo_teacher/features/subject/presentation/bloc/section_bloc.dart';
// import 'package:schoolo_teacher/features/subject/presentation/widgets/class_card.dart';
// import 'package:schoolo_teacher/features/subject/presentation/widgets/class_level_shimmer.dart';
// import 'package:schoolo_teacher/features/subject/presentation/widgets/empty_class_state..dart';
// import 'package:schoolo_teacher/features/subject/presentation/widgets/section_body.dart';

// class ClassLevelBody extends StatefulWidget {
//   final SubjectModel subject;
//  final int subjectId; 
//   const ClassLevelBody({super.key, required this.subject, required this.subjectId});

//   @override
//   State<ClassLevelBody> createState() => _ClassLevelBodyState();
// }

// class _ClassLevelBodyState extends State<ClassLevelBody> {
//   final TextEditingController searchController = TextEditingController();

//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       final classBloc = context.read<ClassBloc>();
//       classBloc.add(
//         LoadClassesEvent(subjectId:widget.subjectId),
//       );
//     });
//   }

//   @override
//   void dispose() {
//     searchController.dispose();
//     super.dispose();
//   }

 

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: CustomAppBar(
//         title: '${widget.subject.name} - ${'class_levels.classes'.tr()}',
//       ),
//       body: BlocBuilder<ClassBloc, ClassState>(
//         builder: (context, state) {
//           if (state is ClassLoading) {
//             return const ClassLevelShimmer();
//           } else if (state is ClassLoaded) {
//             if (state.classes.isEmpty) {
//               return const EmptyClassState();
//             }
//             return _buildClassesGrid(state.classes);
//           } else if (state is ClassError) {
//             return Center(child: Text('Error: ${state.message}'));
//           }
//           return const EmptyClassState();
//         },
//       ),
//     );
//   }

//   Widget _buildClassesGrid(List<ClassModel> classes) {
//     return GridView.builder(
//       scrollDirection: Axis.vertical,
//       padding: EdgeInsets.all(SizeConfig.screenWidth! * 0.08),
//       gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//         mainAxisExtent: SizeConfig.screenHeight! / 5,
//         crossAxisCount: 1,
//         crossAxisSpacing: 10,
//         mainAxisSpacing: 10,
//         childAspectRatio: 0.9,
//       ),
//       itemCount: classes.length,
      
//       itemBuilder: (context, index) => ClassCard(
//         classItem: classes[index],
//         index: index,
       
//         onTap: () => _navigateToSections(classes[index]),
//       ),
//     );
//   }
// void _navigateToSections(ClassModel classItem) async {
//   //  final authLocalDataSource = context.read<AuthLocalDataSource>();
//   final dioClient = DioClient();
//   await Navigator.push(
//     context,
//     MaterialPageRoute(
//       builder: (context) => BlocProvider(
//         create: (context) => SectionBloc(
//           repository: SectionRepositoryImpl(
//             remoteDataSource: SectionRemoteDataSourceImpl(
//               dioClient: dioClient
//             ),
//           ),
//         )..add(LoadSectionsEvent(classId: classItem.id)),
//         child: SectionBody(
//           classItem: classItem,
//           subject: widget.subject,
//         ),
//       ),
//     ),
//   );
// }

// //   void _navigateToSections(ClassModel classItem) async {
// //     // await Navigator.push(
// //     //   context,
// //     //   MaterialPageRoute(
// //     //     builder: (context) =>
// //     //         SectionPage(classItem: classItem, subject: widget.subject),
// //     //   ),
// //     // );
// //     final dioClient = Provider.of<DioClient>(context, listen: false);
// //     await Navigator.push(
// //   context,
// //   MaterialPageRoute(
// //     builder: (context) => BlocProvider(
// //       create: (context) => SectionBloc(
// //         repository: SectionRepositoryImpl(
// //           remoteDataSource: SectionRemoteDataSourceImpl(
// //             dioClient: dioClient,
// //           ),
// //         ),
// //       )..add(LoadSectionsEvent(classId: classItem.id)),
// //       child: SectionBody(
// //         classItem: classItem,
// //         subject: widget.subject,
// //       ),
// //     ),
// //   ),
// // );
// //   }
// }
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:schoolo_teacher/core/network/dio_client.dart';
import 'package:schoolo_teacher/core/utils/size_config.dart';
import 'package:schoolo_teacher/core/widgets/custom_app_bar.dart';
import 'package:schoolo_teacher/features/subject/data/datasource/section_remote_data_source.dart';
import 'package:schoolo_teacher/features/subject/data/models/class_model.dart';
import 'package:schoolo_teacher/features/subject/data/models/subject_model.dart';
import 'package:schoolo_teacher/features/subject/data/repo/section_repository_imp.dart';
import 'package:schoolo_teacher/features/subject/presentation/bloc/class_bloc.dart';
import 'package:schoolo_teacher/features/subject/presentation/bloc/section_bloc.dart';
import 'package:schoolo_teacher/features/subject/presentation/widgets/class_card.dart';
import 'package:schoolo_teacher/features/subject/presentation/widgets/class_level_shimmer.dart';
import 'package:schoolo_teacher/features/subject/presentation/widgets/empty_class_state..dart';
import 'package:schoolo_teacher/features/subject/presentation/widgets/section_body.dart';

class ClassLevelBody extends StatefulWidget {
  final SubjectModel subject;
  final int subjectId;
  
  const ClassLevelBody({
    super.key, 
    required this.subject, 
    required this.subjectId
  });

  @override
  State<ClassLevelBody> createState() => _ClassLevelBodyState();
}

class _ClassLevelBodyState extends State<ClassLevelBody> {
  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final classBloc = context.read<ClassBloc>();
      classBloc.add(LoadClassesEvent(subjectId: widget.subjectId));
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: '${widget.subject.name} - ${'class_levels.classes'.tr()}',
      ),
      body: BlocBuilder<ClassBloc, ClassState>(
        builder: (context, state) {
          if (state is ClassLoading) {
            return const ClassLevelShimmer();
          } else if (state is ClassLoaded) {
            if (state.classes.isEmpty) {
              return const EmptyClassState();
            }
            return _buildClassesGrid(state.classes);
          } else if (state is ClassError) {
            return Center(child: Text('Error: ${state.message}'));
          }
          return const EmptyClassState();
        },
      ),
    );
  }

  Widget _buildClassesGrid(List<ClassModel> classes) {
    return GridView.builder(
      scrollDirection: Axis.vertical,
      padding: EdgeInsets.all(SizeConfig.screenWidth! * 0.08),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        mainAxisExtent: SizeConfig.screenHeight! / 5,
        crossAxisCount: 1,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.9,
      ),
      itemCount: classes.length,
      itemBuilder: (context, index) => ClassCard(
        classItem: classes[index],
        index: index,
        onTap: () => _navigateToSections(classes[index]),
      ),
    );
  }

  void _navigateToSections(ClassModel classItem) async {
    final dioClient = DioClient();
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => BlocProvider(
          create: (context) => SectionBloc(
            repository: SectionRepositoryImpl(
              remoteDataSource: SectionRemoteDataSourceImpl(
                dioClient: dioClient
              ),
            ),
          )..add(LoadSectionsEvent(classId: classItem.id)),
          child: SectionBody(
            classItem: classItem,
            subject: widget.subject,
          ),
        ),
      ),
    );
  }
}