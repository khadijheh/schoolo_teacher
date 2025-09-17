import 'package:flutter/material.dart';
import '../../../../core/utils/constants.dart';
import '../../../../core/utils/size_config.dart';

class ScoreDisplay extends StatelessWidget {
  final String score;
  final double examTotalMarks;

  const ScoreDisplay({
    super.key,
    required this.score,
    required this.examTotalMarks,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: SizeConfig.defualtSize! * 0.8),
      decoration: BoxDecoration(
        color: score.isEmpty
            ? whiteColor.withOpacity(0.3)
            : _getScoreColor(double.tryParse(score) ?? 0),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Text(
          score.isEmpty ? '--' : score,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: score.isEmpty ? blockColor : blockColor,
            fontSize: SizeConfig.defualtSize! * 1.8,
          ),
        ),
      ),
    );
  }

  Color _getScoreColor(double score) {
    final percentage = score / examTotalMarks;

    if (percentage >= 0.8) return Colors.green.shade600;
    if (percentage >= 0.6) return Colors.orange.shade600;
    return Colors.red.shade600;
  }
}