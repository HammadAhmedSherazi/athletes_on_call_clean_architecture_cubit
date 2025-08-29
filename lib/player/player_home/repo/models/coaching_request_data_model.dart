part of 'models.dart';
class CoachRequestApprovalsDataModel {
  final String name;
  final String startTime;
  final String endTime;
  final String status;
  final DateTime date;
  final String imageUrl;

  CoachRequestApprovalsDataModel({
    required this.name,
    required this.startTime,
    required this.endTime,
    required this.status,
    required this.date,
    required this.imageUrl,
  });
}