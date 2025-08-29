part of 'models.dart';
class StepDataModel {
  final String title;
  final String subtitle;
  final bool isActive;

  StepDataModel({
    required this.title,
    required this.subtitle,
    this.isActive = false,
  });

  StepDataModel copyWith({
    String? title,
    String? subtitle,
    bool? isActive,
  }) {
    return StepDataModel(
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  String toString() =>
      'StepDataModel(title: $title, subtitle: $subtitle, isActive: $isActive)';
}
