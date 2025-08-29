part of 'models.dart';
class GameModel {
  final String gameType;
  final String title;
  final String place;
  final DateTime date;
  final String image;
  final String category;

  GameModel({
    required this.gameType,
    required this.title,
    required this.place,
    required this.date,
    required this.image,
    required this.category,
  });

  factory GameModel.fromJson(Map<String, dynamic> json) {
    return GameModel(
      gameType: json['gameType'] as String,
      title: json['title'] as String,
      place: json['place'] as String,
      date: DateTime.parse(json['date'] as String),
      image: json['image'] as String,
      category: ""
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'gameType': gameType,
      'title': title,
      'place': place,
      'date': date.toIso8601String(),
      'image': image,

    };
  }
}

