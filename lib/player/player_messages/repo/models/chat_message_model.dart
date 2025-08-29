part of 'models.dart';
class ChatMessageModel {
  final String userName;
  final String message;
  final DateTime time;
  final bool isUserMessage;
  final List<String>? mediaFile;

  ChatMessageModel({
    required this.userName,
    required this.message,
    required this.time,
    required this.isUserMessage,
    this.mediaFile,
  });
}