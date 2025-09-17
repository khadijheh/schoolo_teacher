import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:schoolo_teacher/features/schedule/presentation/bloc/schedule_bloc.dart';
import 'package:schoolo_teacher/features/schedule/presentation/widgets/schedule_content.dart';

class SchedulePage extends StatefulWidget {
  const SchedulePage({super.key});

  @override
  State<SchedulePage> createState() => _SchedulePageState();
}

class _SchedulePageState extends State<SchedulePage> {
  int _currentDay = DateTime.now().weekday % 7; 

  @override
  void initState() {
    super.initState();
    context.read<ScheduleBloc>().add(FetchTeacherSchedule());
  }

  Future<void> _refreshData() async {
    context.read<ScheduleBloc>().add(FetchTeacherSchedule());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: BlocConsumer<ScheduleBloc, ScheduleState>(
        listener: (context, state) {
          if (state is ScheduleError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        builder: (context, state) {
          return ScheduleContent(
            state: state,
            currentDay: _currentDay,
            onDayChanged: (day) => setState(() => _currentDay = day),
            onRefresh: _refreshData,
          );
        },
      ),
    );
  }
}