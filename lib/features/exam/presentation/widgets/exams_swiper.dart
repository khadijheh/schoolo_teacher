import 'package:flutter/material.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'package:schoolo_teacher/core/widgets/space_widget.dart';
import 'package:schoolo_teacher/features/exam/data/model/exam_model.dart';
import 'package:schoolo_teacher/features/exam/presentation/widgets/build_exam_card.dart';

class ExamsSwiper extends StatelessWidget {
  final List<ExamModel> exams;
  final CardSwiperController controller;
  final String subjectName;
  final CardSwiperOnSwipe onSwipe;
  final CardSwiperOnUndo? onUndo;
  final Function(ExamModel) onExamTap;

  const ExamsSwiper({
    super.key,
    required this.exams,
    required this.controller,
    required this.subjectName,
    required this.onSwipe,
    this.onUndo,
    required this.onExamTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const VerticalSpace(5),
        Expanded(
          child: CardSwiper(
            controller: controller,
            cardsCount: exams.length,
            onSwipe: onSwipe,
            onUndo: onUndo,
            numberOfCardsDisplayed: exams.length >= 3 ? 3 : exams.length,
            backCardOffset: const Offset(40, 40),
            cardBuilder: (context, index, _, __) => ExamCard(
              exam: exams[index],
              subjectName: subjectName,
              onTap: () => onExamTap(exams[index]),
            ),
          ),
        ),
        const VerticalSpace(5),
        _buildActionButtons(),
        const VerticalSpace(5),
      ],
    );
  }

  Widget _buildActionButtons() {
    return Row(mainAxisAlignment: MainAxisAlignment.center, children: []);
  }
}