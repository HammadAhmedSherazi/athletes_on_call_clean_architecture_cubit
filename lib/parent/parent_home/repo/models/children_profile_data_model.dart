part of 'models.dart';
class ChildrenProfileModelData {
  final String name;
  final String category;
  final String gameType;
  final String image;

  ChildrenProfileModelData({
    required this.name,
    required this.category,
    required this.gameType,
    required this.image,
  });

  factory ChildrenProfileModelData.fromJson(Map<String, dynamic> json) {
    return ChildrenProfileModelData(
      name: json['name'] ?? '',
      category: json['category'] ?? '',
      gameType: json['gameType'] ?? '',
      image: json['image'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'category': category,
      'gameType': gameType,
      'image': image,
    };
  }
}
