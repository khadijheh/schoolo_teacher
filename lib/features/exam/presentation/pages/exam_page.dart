// import 'package:easy_localization/easy_localization.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_animate/flutter_animate.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_card_swiper/flutter_card_swiper.dart';
// import 'package:schoolo_teacher/core/utils/constants.dart';
// import 'package:schoolo_teacher/core/utils/size_config.dart';
// import 'package:schoolo_teacher/core/widgets/custom_app_bar.dart';
// import 'package:schoolo_teacher/core/widgets/space_widget.dart';
// import 'package:schoolo_teacher/features/exam/data/model/exam_model.dart';
// import 'package:schoolo_teacher/features/exam/presentation/bloc/exam_bloc.dart';
// import 'package:schoolo_teacher/features/grade/presentation/pages/grade_student.dart';
// import 'package:schoolo_teacher/features/subject/data/models/class_model.dart';
// import 'package:schoolo_teacher/features/subject/data/models/section_model.dart';

// class ExamsPage extends StatefulWidget {
//   final SectionModel section;
//   final ClassModel classItem;
//   final int subjectId;
//   final String subjectName;

//   const ExamsPage({
//     super.key,
//     required this.section,
//     required this.classItem,
//     required this.subjectId,
//     required this.subjectName,
//   });

//   @override
//   State<ExamsPage> createState() => _ExamsPageState();
// }

// class _ExamsPageState extends State<ExamsPage> {
//   final CardSwiperController _controller = CardSwiperController();

//   @override
//   void initState() {
//     super.initState();
//     _loadInitialData();
//   }

//   void _loadInitialData() {
//     context.read<ExamBloc>().add(LoadExams(
//           subjectId: widget.subjectId,
//           classId: widget.classItem.id,
//           sectionId: widget.section.id
//         ));
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: CustomAppBar(
//         title: 'exams_page_title'.tr(
//           namedArgs: {'section': widget.section.name},
//         ),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.refresh),
//             onPressed: _loadInitialData,
//           ),
//         ],
//       ),
//       extendBodyBehindAppBar: true,
//       body: Container(
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topCenter,
//             end: Alignment.centerLeft,
//             colors: [
//               primaryColor.withOpacity(0.1),
//               primaryColor.withOpacity(0.2),
//               primaryColor.withOpacity(0.3),
//               primaryColor.withOpacity(0.4),
//               primaryColor.withOpacity(0.5),
//               secondaryColor.withOpacity(0.4),
//               secondaryColor.withOpacity(0.5),
//             ],
//           ),
//         ),
//         child: BlocConsumer<ExamBloc, ExamState>(
//           listener: (context, state) {
//             if (state.errorMessage != null) {
//               ScaffoldMessenger.of(context).showSnackBar(
//                 SnackBar(content: Text(state.errorMessage!)),
//               );
//             }
//           },
//           builder: (context, state) {
//             if (state.status == ExamStatus.loading) {
//               return Center(child: CircularProgressIndicator());
//             } else if (state.status == ExamStatus.failure) {
//               return Center(
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Text(state.errorMessage ?? 'Error loading exams'),
//                     ElevatedButton(
//                       onPressed: _loadInitialData,
//                       child: const Text('Retry'),
//                     ),
//                   ],
//                 ),
//               );
//             } else if (state.exams.isEmpty) {
//               return Center(
//                 child: Text(
//                   'no_exams_found'.tr(),
//                   style: TextStyle(
//                     fontSize: SizeConfig.defualtSize! * 2.5,
//                     fontWeight: FontWeight.bold,
//                     color: primaryColor,
//                   ),
//                 ).animate().scale(),
//               );
//             }

//             return Column(
//               children: [
//                 VerticalSpace(13),
//                 Expanded(
//                   child: CardSwiper(
//                     controller: _controller,
//                     cardsCount: state.exams.length,
//                     onSwipe: _onSwipe,
//                     onUndo: _onUndo,
//                     numberOfCardsDisplayed: state.exams.length >= 3 ? 3 : state.exams.length,
//                     backCardOffset: Offset(40, 40),
//                     cardBuilder: (context, index, _, __) => 
//                         _buildExamCard(state.exams[index]),
//                   ),
//                 ),
//                 VerticalSpace(5),
//                 _buildActionButtons(),
//                 VerticalSpace(5),
//               ],
//             );
//           },
//         ),
//       ),
//     );
//   }

//   bool _onSwipe(
//     int previousIndex,
//     int? currentIndex,
//     CardSwiperDirection direction,
//   ) {
//     if (direction == CardSwiperDirection.right) {
//       _navigateToExamDetails(
//         context.read<ExamBloc>().state.exams[previousIndex],
//       );
//     }
//     return true;
//   }

//   bool _onUndo(int? previousIndex, int currentIndex, CardSwiperDirection direction) {
//     return true;
//   }

//   Widget _buildExamCard(ExamModel exam) {
//     return GestureDetector(
//       onTap: () => _navigateToExamDetails(exam),
//       child: Container(
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(20),
//           color: Colors.white,
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.1),
//               blurRadius: 20,
//               spreadRadius: 2,
//             ),
//           ],
//         ),
//         child: Column(
//           children: [
//             Container(
//               height: SizeConfig.defualtSize! * 15,
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//                 gradient: LinearGradient(
//                   colors: _getExamGradient(exam.examType),
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                 ),
//               ),
//               child: Center(
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Icon(
//                       _getExamIcon(exam.examType),
//                       size: SizeConfig.defualtSize! * 7,
//                       color: Colors.white,
//                     ),
//                     VerticalSpace(1),
//                     Text(
//                       exam.examType.toUpperCase(),
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: SizeConfig.defualtSize! * 3,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             Container(
//               color: primaryColor.withOpacity(0.2),
//               height: SizeConfig.screenHeight! * 0.47,
//               child: Padding(
//                 padding: EdgeInsets.all(SizeConfig.defualtSize! * 3),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       '${widget.subjectName} - ${exam.targetClassName}',
//                       style: TextStyle(
//                         fontSize: SizeConfig.defualtSize! * 2,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.grey.shade600,
//                       ),
//                     ),
//                     VerticalSpace(1.5),
//                     if (exam.streamTypeDisplay != null) ...[
//                       Text(
//                         exam.streamTypeDisplay!,
//                         style: TextStyle(
//                           fontSize: SizeConfig.defualtSize! * 1.8,
//                           color: Colors.grey.shade600,
//                         ),
//                       ),
//                       VerticalSpace(0.5),
//                     ],
//                     Text(
//                       '${exam.academicYearName} - ${exam.academicTermName}',
//                       style: TextStyle(
//                         fontSize: SizeConfig.defualtSize! * 1.5,
//                         color: Colors.grey.shade600,
//                       ),
//                     ),
//                     VerticalSpace(2),
//                     Divider(),
//                     VerticalSpace(4),
//                     // SizedBox(
//                     //   child:
//                     //   //  exam.isConducted
//                     //   //     ? 
//                     //       Container(
//                     //           padding: EdgeInsets.symmetric(
//                     //             horizontal: SizeConfig.defualtSize! * 0.5,
//                     //             vertical: SizeConfig.defualtSize! * 0.5,
//                     //           ),
//                     //           decoration: BoxDecoration(
//                     //             color: Colors.green.shade50,
//                     //             borderRadius: BorderRadius.circular(20),
//                     //             border: Border.all(color: Colors.green.shade200),
//                     //           ),
//                     //           child: Row(
//                     //             mainAxisSize: MainAxisSize.min,
//                     //             children: [
//                     //               Icon(
//                     //                 Icons.check_circle,
//                     //                 color: Colors.green,
//                     //                 size: SizeConfig.defualtSize! * 3,
//                     //               ),
//                     //               HorizontalSpace(1),
//                     //               Text(
//                     //                 'Done'.tr(),
//                     //                 style: TextStyle(
//                     //                   color: Colors.green.shade800,
//                     //                   fontSize: SizeConfig.defualtSize! * 2.1,
//                     //                 ),
//                     //               ),
//                     //             ],
//                     //           ),
//                     //         )
//                     //       // : ElevatedButton(
//                     //       //     style: ElevatedButton.styleFrom(
//                     //       //       backgroundColor: Colors.orange.shade50,
//                     //       //       foregroundColor: Colors.orange.shade800,
//                     //       //       shape: RoundedRectangleBorder(
//                     //       //         borderRadius: BorderRadius.circular(20),
//                     //       //       ),
//                     //       //       padding: EdgeInsets.symmetric(
//                     //       //         horizontal: SizeConfig.defualtSize! ,
//                     //       //         vertical: SizeConfig.defualtSize! * 0.5,
//                     //       //       ),
//                     //       //     ),
//                     //       //     onPressed: () => _conductExam(exam.id),
//                     //       //     child: Text(
//                     //       //       'Done? '.tr(),
//                     //       //       style: TextStyle(
//                     //       //         fontSize: SizeConfig.defualtSize! * 2.1,
//                     //       //       ),
//                     //       //     ),
//                     //       //   ),
//                     // ),
//                     //                   VerticalSpace(3),

//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         _buildDetailItem(
//                           icon: Icons.calendar_today,
//                           text: '${exam.examDate.day}/${exam.examDate.month}/${exam.examDate.year}',
//                         ),
//                         _buildDetailItem(
//                           icon: Icons.score,
//                           text: 'max_score'.tr(
//                             namedArgs: {'score': exam.totalMarks.toString()},
//                           ),
//                         ),
//                       ],
//                     ),
//                     VerticalSpace(2),
//                     // if (exam.isConducted)
//                   //     Container(
//                   //       padding: EdgeInsets.symmetric(
//                   //         horizontal: SizeConfig.defualtSize! * 0.5,
//                   //         vertical: SizeConfig.defualtSize! * 0.5,
//                   //       ),
//                   //       decoration: BoxDecoration(
//                   //         color: Colors.green.shade50,
//                   //         borderRadius: BorderRadius.circular(20),
//                   //         border: Border.all(color: Colors.green.shade200),
//                   //       ),
//                   //       child: Row(
//                   //         mainAxisSize: MainAxisSize.min,
//                   //         children: [
//                   //           Icon(
//                   //             Icons.check_circle,
//                   //             color: Colors.green,
//                   //             size: SizeConfig.defualtSize! * 3,
//                   //           ),
//                   //           HorizontalSpace(1),
//                   //           Text(
//                   //             'marks_entered'.tr(),
//                   //             style: TextStyle(
//                   //               color: Colors.green.shade800,
//                   //               fontSize: SizeConfig.defualtSize! * 2.1,
//                   //             ),
//                   //           ),
//                   //         ],
//                   //       ),
//                   //     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildDetailItem({required IconData icon, required String text}) {
//     return Row(
//       children: [
//         Icon(icon, size: SizeConfig.defualtSize! * 3, color: primaryColor),
//         SizedBox(width: 5),
//         Text(
//           text,
//           style: TextStyle(
//             fontSize: SizeConfig.defualtSize! * 2,
//             color: Colors.grey.shade700,
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildActionButtons() {
//     return Row(mainAxisAlignment: MainAxisAlignment.center, children: []);
//   }
// //  Color _getStreamTypeColor(String? streamType) {
// //     switch (streamType) {
// //       case 'General':
// //         return Colors.blue;
// //       case 'Scientific':
// //         return Colors.green;
// //       case 'Literary':
// //         return Colors.purple;
// //       default:
// //         return Colors.grey;
// //     }
// //   }
// //   Widget _buildConductButton(ExamModel exam) {
// //     return exam.isConducted
// //         ? Container(
// //             padding: EdgeInsets.symmetric(
// //               horizontal: SizeConfig.defualtSize! * 1,
// //               vertical: SizeConfig.defualtSize! * 0.5,
// //             ),
// //             decoration: BoxDecoration(
// //               color: Colors.green.shade50,
// //               borderRadius: BorderRadius.circular(20),
// //               border: Border.all(color: Colors.green.shade200),
// //             ),
// //             child: Row(
// //               mainAxisSize: MainAxisSize.min,
// //               children: [
// //                 Icon(Icons.check_circle, color: Colors.green),
// //                 SizedBox(width: 5),
// //                 Text('تم إجراء الاختبار'),
// //               ],
// //             ),
// //           )
// //         : ElevatedButton(
// //             style: ElevatedButton.styleFrom(
// //               backgroundColor: Colors.orange.shade50,
// //               foregroundColor: Colors.orange.shade800,
// //             ),
// //             onPressed: () => _conductExam(exam.id),
// //             child: Text('إجراء الاختبار'),
// //           );
// //   }

//   // void _conductExam(int examId) {
//   //   context.read<ExamBloc>().add(MarkExamAsConducted(examId: examId));
//   // }

//   List<Color> _getExamGradient(String examType) {
//     switch (examType.toLowerCase()) {
//       case 'midterm':
//         return [
//           primaryColor,
//           Colors.blueAccent.shade400,
//           secondaryColor.withOpacity(0.6),
//         ];
//       case 'final':
//         return [
//           Colors.red.shade600,
//           primaryColor.withOpacity(0.7),
//           Colors.deepPurpleAccent.withOpacity(0.6),
//         ];
//       case 'quiz':
//         return [
//           Colors.orange.shade700,
//           primaryColor.withOpacity(0.7),
//           secondaryColor.withOpacity(0.5),
//         ];
//       default:
//         return [
//           primaryColor,
//           Colors.blueAccent,
//           secondaryColor.withOpacity(0.6),
//         ];
//     }
//   }

//   IconData _getExamIcon(String examType) {
//     switch (examType.toLowerCase()) {
//       case 'midterm':
//         return Icons.assignment_turned_in;
//       case 'final':
//         return Icons.assignment;
//       case 'quiz':
//         return Icons.quiz;
//       default:
//         return Icons.school;
//     }
//   }

//   void _navigateToExamDetails(ExamModel exam) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => ExamDetailsPage(
//           exam: exam,
//           classItem: widget.classItem,
//           section: widget.section,
//           subject: widget.subjectName,
//           onSaveScores: (scores) {
//             context.read<ExamBloc>().add(LoadExams(
//                   subjectId: widget.subjectId,
//                   classId: widget.classItem.id,
//                   sectionId: widget.section.id
//                 ));

//           },
//         ),
//       ),
//     );
//   }
// }
//*************
//
//
//
//
//
// */

// import 'package:easy_localization/easy_localization.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_card_swiper/flutter_card_swiper.dart';
// import 'package:schoolo_teacher/core/utils/constants.dart';
// import 'package:schoolo_teacher/core/widgets/custom_app_bar.dart';
// import 'package:schoolo_teacher/features/exam/data/model/exam_model.dart';
// import 'package:schoolo_teacher/features/exam/presentation/bloc/exam_bloc.dart';
// import 'package:schoolo_teacher/features/grade/presentation/pages/grade_student.dart';
// import 'package:schoolo_teacher/features/subject/data/models/class_model.dart';
// import 'package:schoolo_teacher/features/subject/data/models/section_model.dart';
// import 'package:schoolo_teacher/features/exam/presentation/widgets/exams_empty_state.dart';
// import 'package:schoolo_teacher/features/exam/presentation/widgets/exams_error_state.dart';
// import 'package:schoolo_teacher/features/exam/presentation/widgets/exams_swiper.dart';

// class ExamsPage extends StatefulWidget {
//   final SectionModel section;
//   final ClassModel classItem;
//   final int subjectId;
//   final String subjectName;

//   const ExamsPage({
//     super.key,
//     required this.section,
//     required this.classItem,
//     required this.subjectId,
//     required this.subjectName,
//   });

//   @override
//   State<ExamsPage> createState() => _ExamsPageState();
// }

// class _ExamsPageState extends State<ExamsPage> {
//   final CardSwiperController _controller = CardSwiperController();

//   @override
//   void initState() {
//     super.initState();
//     _loadInitialData();
//   }

//   void _loadInitialData() {
//     context.read<ExamBloc>().add(LoadExams(
//           subjectId: widget.subjectId,
//           classId: widget.classItem.id,
//           sectionId: widget.section.id
//         ));
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: CustomAppBar(
//         title: 'exams_page_title'.tr(
//           namedArgs: {'section': widget.section.name},
//         ),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.refresh),
//             onPressed: _loadInitialData,
//           ),
//         ],
//       ),
//       extendBodyBehindAppBar: true,
//       body: Container(
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topCenter,
//             end: Alignment.centerLeft,
//             colors: [
//               primaryColor.withOpacity(0.1),
//               primaryColor.withOpacity(0.2),
//               primaryColor.withOpacity(0.3),
//               primaryColor.withOpacity(0.4),
//               primaryColor.withOpacity(0.5),
//               secondaryColor.withOpacity(0.4),
//               secondaryColor.withOpacity(0.5),
//             ],
//           ),
//         ),
//         child: BlocConsumer<ExamBloc, ExamState>(
//           listener: (context, state) {
//             if (state.errorMessage != null) {
//               ScaffoldMessenger.of(context).showSnackBar(
//                 SnackBar(content: Text(state.errorMessage!)),
//               );
//             }
//           },
//           builder: (context, state) {
//             if (state.status == ExamStatus.loading) {
//               return const Center(child: CircularProgressIndicator());
//             } else if (state.status == ExamStatus.failure) {
//               return ExamsErrorState(
//                 errorMessage: state.errorMessage,
//                 onRetry: _loadInitialData,
//               );
//             } else if (state.exams.isEmpty) {
//               return const ExamsEmptyState();
//             }

//             return ExamsSwiper(
//               exams: state.exams,
//               controller: _controller,
//               subjectName: widget.subjectName,
//               onSwipe: _onSwipe,
//               onUndo: _onUndo,
//               onExamTap: _navigateToExamDetails,
//             );
//           },
//         ),
//       ),
//     );
//   }

//   bool _onSwipe(
//     int previousIndex,
//     int? currentIndex,
//     CardSwiperDirection direction,
//   ) {
//     if (direction == CardSwiperDirection.right) {
//       _navigateToExamDetails(
//         context.read<ExamBloc>().state.exams[previousIndex],
//       );
//     }
//     return true;
//   }

//   bool _onUndo(
//     int? previousIndex,
//     int currentIndex,
//     CardSwiperDirection direction,
//   ) {
//     return true;
//   }

//   void _navigateToExamDetails(ExamModel exam) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => ExamDetailsPage(
//           exam: exam,
//           classItem: widget.classItem,
//           section: widget.section,
//           subject: widget.subjectName,
//           onSaveScores: (scores) {
//             context.read<ExamBloc>().add(LoadExams(
//                   subjectId: widget.subjectId,
//                   classId: widget.classItem.id,
//                   sectionId: widget.section.id
//                 ));
//           },
//         ),
//       ),
//     );
//   }
// }

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'package:schoolo_teacher/core/utils/constants.dart';
import 'package:schoolo_teacher/core/widgets/custom_app_bar.dart';
import 'package:schoolo_teacher/features/exam/data/model/exam_model.dart';
import 'package:schoolo_teacher/features/exam/presentation/bloc/exam_bloc.dart';
import 'package:schoolo_teacher/features/grade/presentation/pages/grade_student.dart';
import 'package:schoolo_teacher/features/subject/data/models/class_model.dart';
import 'package:schoolo_teacher/features/subject/data/models/section_model.dart';
import 'package:schoolo_teacher/features/exam/presentation/widgets/exams_empty_state.dart';
import 'package:schoolo_teacher/features/exam/presentation/widgets/exams_error_state.dart';
import 'package:schoolo_teacher/features/exam/presentation/widgets/exams_swiper.dart';
import 'package:schoolo_teacher/features/exam/presentation/widgets/exam_filter.dart';

class ExamsPage extends StatefulWidget {
  final SectionModel section;
  final ClassModel classItem;
  final int subjectId;
  final String subjectName;

  const ExamsPage({
    super.key,
    required this.section,
    required this.classItem,
    required this.subjectId,
    required this.subjectName,
  });

  @override
  State<ExamsPage> createState() => _ExamsPageState();
}

class _ExamsPageState extends State<ExamsPage> {
  final CardSwiperController _controller = CardSwiperController();
  ExamFilterType _currentFilter = ExamFilterType.all;
  List<ExamModel> _filteredExams = [];

  @override
  void initState() {
    super.initState();
    _loadInitialData();
  }

  void _loadInitialData() {
    context.read<ExamBloc>().add(LoadExams(
          subjectId: widget.subjectId,
          classId: widget.classItem.id,
          sectionId: widget.section.id
        ));
  }

  List<ExamModel> _applyFilter(List<ExamModel> exams, ExamFilterType filter) {
    if (filter == ExamFilterType.all) return exams;
    
    return exams.where((exam) {
      final examType = exam.examType.toLowerCase();
      switch (filter) {
        case ExamFilterType.finalExam:
          return examType == 'final' || examType.contains('final');
        case ExamFilterType.midterm:
          return examType == 'midterm' || examType.contains('midterm');
        case ExamFilterType.quiz:
          return examType == 'quiz' || examType.contains('quiz');
       
        default:
          return true;
      }
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'exams_page_title'.tr(
          namedArgs: {'section': widget.section.name},
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadInitialData,
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.centerLeft,
            colors: [
              primaryColor.withOpacity(0.1),
              primaryColor.withOpacity(0.2),
              primaryColor.withOpacity(0.3),
              primaryColor.withOpacity(0.4),
              primaryColor.withOpacity(0.5),
              secondaryColor.withOpacity(0.4),
              secondaryColor.withOpacity(0.5),
            ],
          ),
        ),
        child: BlocConsumer<ExamBloc, ExamState>(
          listener: (context, state) {
            if (state.errorMessage != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.errorMessage!)),
              );
            }
          },
          builder: (context, state) {
            if (state.status == ExamStatus.loading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state.status == ExamStatus.failure) {
              return ExamsErrorState(
                errorMessage: state.errorMessage,
                onRetry: _loadInitialData,
              );
            }

            _filteredExams = _applyFilter(state.exams, _currentFilter);

            if (_filteredExams.isEmpty) {
              return Column(
                children: [
                  _buildFilterSection(),
                  Expanded(child: ExamsEmptyState(
                    isFiltered: _currentFilter != ExamFilterType.all,
                  )),
                ],
              );
            }

            return Column(
              children: [
                _buildFilterSection(),
                Expanded(
                  child: ExamsSwiper(
                    exams: _filteredExams,
                    controller: _controller,
                    subjectName: widget.subjectName,
                    onSwipe: _onSwipe,
                    onUndo: _onUndo,
                    onExamTap: _navigateToExamDetails,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildFilterSection() {
    return Container(
      decoration: BoxDecoration(
        color: primaryColor.withOpacity(0.09), // خلفية بيضاء شفافة
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
       
          _buildFilterChips(),
        ],
      ),
    );
  }

  Widget _buildFilterChips() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: ExamFilterType.values.map((filterType) {
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 4),
            child: FilterChip(
              label: Text(
                filterType.displayName,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: _currentFilter == filterType ? Colors.white : primaryColor,
                ),
              ),
              selected: _currentFilter == filterType,
              onSelected: (selected) {
                setState(() {
                  _currentFilter = filterType;
                });
              },
              backgroundColor: Colors.white,
              selectedColor: primaryColor,
              checkmarkColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide(
                  color: primaryColor,
                  width: 1,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  bool _onSwipe(
    int previousIndex,
    int? currentIndex,
    CardSwiperDirection direction,
  ) {
    if (direction == CardSwiperDirection.right) {
      _navigateToExamDetails(_filteredExams[previousIndex]);
    }
    return true;
  }

  bool _onUndo(
    int? previousIndex,
    int currentIndex,
    CardSwiperDirection direction,
  ) {
    return true;
  }

  void _navigateToExamDetails(ExamModel exam) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ExamDetailsPage(
          exam: exam,
          classItem: widget.classItem,
          section: widget.section,
          subject: widget.subjectName,
          onSaveScores: (scores) {
            context.read<ExamBloc>().add(LoadExams(
                  subjectId: widget.subjectId,
                  classId: widget.classItem.id,
                  sectionId: widget.section.id
                ));
          },
        ),
      ),
    );
  }
}