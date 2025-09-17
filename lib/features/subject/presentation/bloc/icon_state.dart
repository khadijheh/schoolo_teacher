

import 'package:schoolo_teacher/features/subject/data/models/icon_model.dart';

abstract class IconState {}

class IconInitial extends IconState {}

class IconLoading extends IconState {}

class IconLoaded extends IconState {
  final List<IconModel> icons;

  IconLoaded({required this.icons});
}

class IconByIdLoaded extends IconState {
  final IconModel icon;

  IconByIdLoaded({required this.icon});
}

class IconError extends IconState {
  final String message;

  IconError({required this.message});
}