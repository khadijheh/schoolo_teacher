
abstract class IconEvent {}

class LoadIconsEvent extends IconEvent {}

class LoadIconByIdEvent extends IconEvent {
  final int id;

  LoadIconByIdEvent({required this.id});
}