part of 'models.dart';
class BookedGameModel {
  final String title;
  final String gameType;
  final String type;
  final String category;
  final DateTime date;
  final String image;

  BookedGameModel({
    required this.title,
    required this.type,
    required this.category,
    required this.date,
    required this.image,
    required this.gameType
  });

  // Factory constructor for creating an instance from JSON
  factory BookedGameModel.fromJson(Map<String, dynamic> json) {
    return BookedGameModel(
      title: json['title'] ?? '',
      type: json['type'] ?? '',
      gameType: json['game_type'] ?? '',
      category: json['category'] ?? '',
      date: DateTime.parse(json['date']),
      image: json['image'] ?? '',
    );
  }

  // Method for converting instance to JSON
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'type': type,
      'category': category,
      'date': date.toIso8601String(),
      'image': image,
    };
  }
}

