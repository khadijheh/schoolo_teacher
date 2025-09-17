// import 'package:flutter/material.dart';
// import 'package:schoolo_teacher/features/exam/data/model/exam_model.dart';
// import '../../../subject/data/models/class_model.dart';
// import '../../../../core/utils/constants.dart';
// import '../../../../core/utils/size_config.dart';

// class HeaderSection extends StatelessWidget {
//   final ExamModel exam;
//   final String subject;
//   final ClassModel classItem;
  

//   const HeaderSection({
//     super.key,
//     required this.exam,
//     required this.subject,
//     required this.classItem,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       padding: EdgeInsets.all(SizeConfig.defualtSize! * 2),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: [primaryColor, Colors.blueAccent.shade400],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         borderRadius: const BorderRadius.only(
//           bottomLeft: Radius.circular(24),
//           bottomRight: Radius.circular(24),
//         ),
//         boxShadow: [
//           BoxShadow(
//             color: primaryColor.withOpacity(0.3),
//             blurRadius: 10,
//             offset: const Offset(0, 5),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               CircleAvatar(
//                 radius: SizeConfig.defualtSize! * 3.5,
//                 backgroundColor: Colors.white.withOpacity(0.2),
//                 child: Icon(
//                   Icons.assignment_outlined,
//                   size: SizeConfig.defualtSize! * 4,
//                   color: blockColor,
//                 ),
//               ),
//               SizedBox(width: SizeConfig.defualtSize! * 2),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       exam.examType.toUpperCase(),
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: SizeConfig.defualtSize! * 2.2,
//                         fontWeight: FontWeight.bold,
//                       ),
//                       maxLines: 2,
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                     SizedBox(height: SizeConfig.defualtSize! * 0.5),
//                     Text(
//                       '$subject - ${classItem.name}',
//                       style: TextStyle(
//                         color: Colors.white.withOpacity(0.9),
//                         fontSize: SizeConfig.defualtSize! * 1.6,
//                       ),
//                       maxLines: 2,
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//           SizedBox(height: SizeConfig.defualtSize! * 2),
//           SingleChildScrollView(
//             scrollDirection: Axis.horizontal,
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 _buildExamInfoChip(
//                   icon: Icons.today,
//                   label: _formatDate(exam.examDate),
//                 ),
//                 _buildExamInfoChip(
//                   icon: Icons.score_outlined,
//                   label: 'Total: ${exam.totalMarks}',
//                 ),
//                 _buildExamInfoChip(
//                   icon: Icons.assignment_turned_in_outlined,
//                   label: exam.isConducted ? 'Completed' : 'Pending',
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildExamInfoChip({required IconData icon, required String label}) {
//     return Container(
//       padding: EdgeInsets.symmetric(
//         horizontal: SizeConfig.defualtSize! * 1.5,
//         vertical: SizeConfig.defualtSize! * 0.8,
//       ),
//       decoration: BoxDecoration(
//         color: Colors.white.withOpacity(0.2),
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(color: Colors.white.withOpacity(0.3)),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(
//             icon,
//             size: SizeConfig.defualtSize! * 1.8,
//             color: secondaryColor,
//           ),
//           SizedBox(width: SizeConfig.defualtSize! * 0.5),
//           Text(
//             label,
//             style: TextStyle(
//               color: blockColor,
//               fontSize: SizeConfig.defualtSize! * 1.4,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   String _formatDate(DateTime date) {
//     return '${date.day}/${date.month}/${date.year}';
//   }
// }
import 'package:flutter/material.dart';
import 'package:schoolo_teacher/core/widgets/space_widget.dart';
import 'package:schoolo_teacher/features/exam/data/model/exam_model.dart';
import '../../../subject/data/models/class_model.dart';
import '../../../subject/data/models/section_model.dart';
import '../../../../core/utils/constants.dart';
import '../../../../core/utils/size_config.dart';

class HeaderSection extends StatelessWidget {
  final ExamModel exam;
  final String subject;
  final ClassModel classItem;
  final SectionModel section;

  const HeaderSection({
    super.key,
    required this.exam,
    required this.subject,
    required this.classItem,
    required this.section,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(SizeConfig.defualtSize! * 2),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [primaryColor, Colors.blueAccent.shade400],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
        boxShadow: [
          BoxShadow(
            color: primaryColor.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: SizeConfig.defualtSize! * 3.5,
                backgroundColor: Colors.white.withOpacity(0.2),
                child: Icon(
                  Icons.assignment_outlined,
                  size: SizeConfig.defualtSize! * 4,
                  color: blockColor,
                ),
              ),
              SizedBox(width: SizeConfig.defualtSize! * 2),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      exam.examType.toUpperCase(),
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: SizeConfig.defualtSize! * 2.2,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: SizeConfig.defualtSize! * 0.5),
                    Container(width: SizeConfig.screenWidth!*0.75,
                    decoration: BoxDecoration(color: secondaryColor.withOpacity(0.3),borderRadius: BorderRadius.circular(20)),
                      child: Text(
                        textAlign: TextAlign.center,
                        '$subject - ${classItem.name} - ${section.name}',
                        style: TextStyle(
                          color: blockColor.withOpacity(0.9),
                          fontSize: SizeConfig.defualtSize! * 1.6,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: SizeConfig.defualtSize! * 2),
          // SingleChildScrollView(
          //   scrollDirection: Axis.horizontal,
          //   child: Row(
          //     mainAxisAlignment: MainAxisAlignment.spaceAround,
          //     children: [
          //       _buildExamInfoChip(
          //         icon: Icons.today,
          //         label: _formatDate(exam.examDate),
          //       ),
          //       _buildExamInfoChip(
          //         icon: Icons.score_outlined,
          //         label: 'Total: ${exam.totalMarks}',
          //       ),
          //     ],
          //   ),
          // ),
          Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildExamInfoChip(
                  icon: Icons.today,
                  label: _formatDate(exam.examDate),
                ),
                HorizontalSpace(10),
                _buildExamInfoChip(
                  icon: Icons.score_outlined,
                  label: 'Total: ${exam.totalMarks}',
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildExamInfoChip({required IconData icon, required String label}) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.defualtSize! * 1.5,
        vertical: SizeConfig.defualtSize! * 0.8,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: SizeConfig.defualtSize! * 1.8,
            color: secondaryColor,
          ),
          SizedBox(width: SizeConfig.defualtSize! * 0.5),
          Text(
            label,
            style: TextStyle(
              color: blockColor,
              fontSize: SizeConfig.defualtSize! * 1.4,
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}