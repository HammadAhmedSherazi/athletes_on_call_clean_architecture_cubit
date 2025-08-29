part of 'models.dart';
class CoachRequestDataModel {
  final String title;
  final String image;
  final String gameType;
  final String playerCategory;
  final String location;
  final DateTime date;
  final String coachName;
  final String coachImage;
  final bool isConfirmed;

  CoachRequestDataModel({
    required this.title,
    required this.image,
    required this.gameType,
    required this.playerCategory,
    required this.location,
    required this.date,
    required this.coachName,
    required this.coachImage,
    required this.isConfirmed,
  });

  factory CoachRequestDataModel.fromJson(Map<String, dynamic> json) {
    return CoachRequestDataModel(
      title: json['title'],
      image: json['image'],
      gameType: json['gameType'],
      playerCategory: json['player_category'],
      location: json['location'],
      date: DateTime.parse(json['date']),
      coachName: json['coachName'],
      coachImage: json['coachImage'],
      isConfirmed: json['isConfirmed'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'image': image,
      'gameType': gameType,
      'player_category': playerCategory,
      'location': location,
      'date': date.toIso8601String(),
      'coachName': coachName,
      'coachImage': coachImage,
      'isConfirmed': isConfirmed,
    };
  }
}
