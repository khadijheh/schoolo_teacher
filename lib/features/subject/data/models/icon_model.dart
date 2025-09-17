// features/subject/data/models/icon_model.dart
class IconModel {
  final int id;
  final String name;
  final String url;
  final DateTime createdAt;

  IconModel({
    required this.id,
    required this.name,
    required this.url,
    required this.createdAt,
  });

  factory IconModel.fromJson(Map<String, dynamic> json) {
    return IconModel(
      id: json['id'],
      name: json['name'],
      url: json['url'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }
}