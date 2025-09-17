import 'package:flutter/material.dart';
import 'package:schoolo_teacher/features/schedule/data/model/schedule_model.dart';
import 'package:schoolo_teacher/features/schedule/presentation/bloc/schedule_bloc.dart';
import 'package:schoolo_teacher/features/schedule/presentation/pages/schedule_item.dart';
import 'package:schoolo_teacher/features/schedule/presentation/widgets/day_selector.dart';
import 'package:schoolo_teacher/features/schedule/presentation/widgets/empty_schedule.dart';
import 'package:schoolo_teacher/features/schedule/presentation/widgets/schedule_timeline.dart';

class ScheduleContent extends StatelessWidget {
  final ScheduleState state;
  final int currentDay;
  final ValueChanged<int> onDayChanged;
  final Future<void> Function() onRefresh;

   ScheduleContent({
    super.key,
    required this.state,
    required this.currentDay,
    required this.onDayChanged,
    required this.onRefresh,
  });
Map<int, List<ScheduleItem>> _mapApiResponseToUiModel(List<ScheduleModel> schedule) {
  debugPrint('Mapping API response to UI model');
  final Map<int, List<ScheduleItem>> result = {};
  
  for (var item in schedule) {
    final day = item.dayOfWeek % 7; // Ensure it's within 0-6 range
    final timeDisplay = '${item.startSlot.substring(0, 5)} - ${item.endSlot.substring(0, 5)}';
    
    final scheduleItem = ScheduleItem(
      time: timeDisplay,
      subject: item.subjectName,
      classroom: item.sectionName,
      icon: _getIconForSubject(item.subjectName),
      color: _getColorForSubject(item.subjectName),
    );
    debugPrint('Current day ($currentDay) schedule: ');

    result.putIfAbsent(day, () => []).add(scheduleItem);
  }
  
  debugPrint('Mapped ${schedule.length} items to ${result.length} days');
  return result;
}

final List<IconData> educationalIcons = [
  Icons.school,
  Icons.menu_book,
  Icons.calculate,
  Icons.science,
  Icons.history_edu,
  Icons.language,
  Icons.color_lens,
  Icons.music_note,
  Icons.psychology,
  Icons.computer,
  Icons.biotech,
  Icons.architecture,
  Icons.eco,
  Icons.health_and_safety,
  Icons.sports_baseball,
  Icons.grade,
  Icons.lightbulb,
  Icons.timeline,
  Icons.bar_chart,
  Icons.map,
  Icons.public,
];

final List<Color> educationalColors = [
  Colors.blue,
  Colors.green,
  Colors.purple,
  Colors.orange,
  Colors.red,
  Colors.teal,
  Colors.indigo,
  Colors.pink,
  Colors.cyan,
  Colors.lime,
  Colors.amber,
  Colors.brown,
  Colors.deepPurple,
  Colors.deepOrange,
  Colors.lightBlue,
];

IconData _getIconForSubject(String subject) {
  final index = subject.hashCode % educationalIcons.length;
  return educationalIcons[index.abs()]; 
}

Color _getColorForSubject(String subject) {
  final index = subject.hashCode % educationalColors.length;
  return educationalColors[index.abs()]; 
}
  @override
  Widget build(BuildContext context) {
    if (state is ScheduleInitial || state is ScheduleLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state is ScheduleError) {
      return Center(child: Text('Error: ${(state as ScheduleError).message}'));
    }

  //   if (state is ScheduleLoaded) {
  //     final schedule = _mapApiResponseToUiModel((state as ScheduleLoaded).schedule);
  //     final currentDaySchedule = schedule[currentDay] ?? [];

  //     return RefreshIndicator(
  //       onRefresh: onRefresh,
  //       color: Theme.of(context).primaryColor,
  //       child: CustomScrollView(
  //         physics: const BouncingScrollPhysics(),
  //         slivers: [
  //           SliverPersistentHeader(
  //             pinned: true,
  //             delegate: _DaySelectorDelegate(
  //               currentDay: currentDay,
  //               onDaySelected: onDayChanged,
  //             ),
  //           ),
  //           if (currentDaySchedule.isEmpty)
  //             const SliverFillRemaining(child: EmptySchedule())
  //           else
  //             SliverList(
  //               delegate: SliverChildBuilderDelegate(
  //                 (context, index) => ScheduleTimelineTile(
  //                   index: index,
  //                   items: currentDaySchedule,
  //                 ),
  //                 childCount: currentDaySchedule.length,
  //               ),
  //             ),
  //         ],
  //       ),
  //     );
  //   }

  //   return Container();
  // }
   if (state is ScheduleLoaded) {
    final schedule = _mapApiResponseToUiModel((state as ScheduleLoaded).schedule);
    final currentDaySchedule = schedule[currentDay] ?? [];

    return Column(
      children: [
        // DaySelector ثابت في الأعلى
        DaySelector(
          currentDay: currentDay,
          onDaySelected: onDayChanged,
        ),
        
        // الجزء القابل للتمرير
        Expanded(
          child: RefreshIndicator(
            onRefresh: onRefresh,
            color: Theme.of(context).primaryColor,
            child: currentDaySchedule.isEmpty
                ? const EmptySchedule()
                : ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    itemCount: currentDaySchedule.length,
                    itemBuilder: (context, index) => ScheduleTimelineTile(
                      index: index,
                      items: currentDaySchedule,
                    ),
                  ),
          ),
        ),
      ],
    );
  }

  return Container();
}
}

class DaySelectorDelegate extends SliverPersistentHeaderDelegate {
  final int currentDay;
  final Function(int) onDaySelected;

  DaySelectorDelegate({required this.currentDay, required this.onDaySelected});

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return DaySelector(currentDay: currentDay, onDaySelected: onDaySelected);
  }

  @override
  double get maxExtent => 96;

  @override
  double get minExtent => 96;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
    return true;
  }
}