import 'package:flutter/material.dart';
import 'package:schoolo_teacher/features/auth/data/datasource/auth_local_datasource.dart';
import 'package:schoolo_teacher/features/auth/data/models/auth_model.dart';
import 'package:schoolo_teacher/features/start_app/presentation/widgets/home_page_body.dart';

class HomePageView extends StatefulWidget {
  final TeacherModel? teacher;
  final  AuthLocalDataSource? authLocalDataSource;
  const HomePageView({super.key, this.teacher,  this.authLocalDataSource});

  @override
  State<HomePageView> createState() => _HomePageViewState();
}

class _HomePageViewState extends State<HomePageView> {
  ThemeMode _themeMode = ThemeMode.light;

  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light
          ? ThemeMode.dark
          : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: HomePageBody(
        onToggleTheme: _toggleTheme,
        themeMode: _themeMode,
        authLocalDataSource: widget.authLocalDataSource,
        teacher: widget.teacher,
      ),
    );
  }
}