// class ClassModel {
//   final int id;
//   final String name;
//   final String description;

//   final int sectionsCount;
//   ClassModel({
//     required this.id,
//     required this.name,
//     required this.description,

//     required this.sectionsCount,
//   });

//   factory ClassModel.fromJson(Map<String, dynamic> json) {
//     return ClassModel(
//       id: json['id'],
//       name: json['name'],
//       description: json['description'],

//       sectionsCount: json['sections_count'],
//     );
//   }
// }
class ClassModel {
  final int id;
  final String name;
  final String description;
  final int sectionsCount;

  ClassModel({
    required this.id,
    required this.name,
    required this.description,
    required this.sectionsCount,
  });

  factory ClassModel.fromJson(Map<String, dynamic> json) {
    return ClassModel(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      sectionsCount: json['sections_count'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'sections_count': sectionsCount,
    };
  }
}
