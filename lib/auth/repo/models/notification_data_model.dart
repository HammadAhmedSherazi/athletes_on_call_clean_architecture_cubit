part of 'models.dart';
class NotificationDataModel {
  final String image;
  final String title;
  final String subtitle;
  final DateTime date;
  final String userName;

  NotificationDataModel({
    required this.image,
    required this.title,
    required this.subtitle,
    required this.date,
    required this.userName,
  });

  // Optional: JSON serialization
  factory NotificationDataModel.fromJson(Map<String, dynamic> json) {
    return NotificationDataModel(
      image: json['image'] as String,
      title: json['title'] as String,
      subtitle: json['subtitle'] as String,
      date: DateTime.parse(json['date'] as String),
      userName: json['userName'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'image': image,
      'title': title,
      'subtitle': subtitle,
      'date': date.toIso8601String(),
      'userName': userName,
    };
  }
}
