part of 'models.dart';

class MessageRequestDataModel {
  final String name;
  final String image;
  final String message;
 

  MessageRequestDataModel({
    required this.name,
    required this.image,
    required this.message,
    
  });

  factory MessageRequestDataModel.fromJson(Map<String, dynamic> json) {
    return MessageRequestDataModel(
      name: json['name'] ?? '',
      image: json['image'] ?? '',
      message: json['message'] ?? '',
      
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'image': image,
      'message': message,
      
    };
  }
}
