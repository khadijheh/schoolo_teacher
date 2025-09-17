import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:schoolo_teacher/core/utils/size_config.dart';
import 'package:schoolo_teacher/features/schedule/presentation/pages/schedule_item.dart';
import 'package:schoolo_teacher/features/schedule/presentation/widgets/class_details_sheet.dart';
import 'package:schoolo_teacher/features/schedule/presentation/widgets/schedule_item_card.dart';
import 'package:schoolo_teacher/features/schedule/presentation/widgets/time_card.dart';
import 'package:schoolo_teacher/features/schedule/presentation/widgets/timeline_indicator.dart';
import 'package:timeline_tile/timeline_tile.dart';

class ScheduleTimelineTile extends StatelessWidget {
  final int index;
  final List<ScheduleItem> items;

  const ScheduleTimelineTile({
    super.key,
    required this.index,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    final item = items[index];

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: SizeConfig.screenWidth! / 22),
      child: TimelineTile(
        alignment: TimelineAlign.center,
        isFirst: index == 0,
        isLast: index == items.length - 1,
        beforeLineStyle: LineStyle(
          color: Colors.grey.withOpacity(0.3),
          thickness: 3,
        ),
        afterLineStyle: LineStyle(
          color: Colors.grey.withOpacity(0.3),
          thickness: 3,
        ),
        indicatorStyle: IndicatorStyle(
          width: SizeConfig.defualtSize! * 5,
          height: SizeConfig.defualtSize! * 5,
          indicator: TimelineIndicator(item: item),
          padding: const EdgeInsets.all(8),
        ),
        startChild: TimeCard(item: item),
        endChild: ScheduleItemCard(
          item: item,
          onTap: () => _viewClassDetails(context, item),
        ),
      ).animate(delay: (100 * index).ms)
       .fadeIn(curve: Curves.easeOutCubic)
       .slideY(begin: 0.2, curve: Curves.easeOutBack),
    );
  }

  void _viewClassDetails(BuildContext context, ScheduleItem item) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xffe6e6e6),
      builder: (context) => ClassDetailsSheet(item: item),
    );
  }
}