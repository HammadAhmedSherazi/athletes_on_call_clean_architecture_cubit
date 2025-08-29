part of 'generic_widgets.dart';
class DetailInfoWidget extends StatelessWidget {
  final String title;
  final String description;
  const DetailInfoWidget({super.key, required this.title, required this.description});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 3,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppTextTheme().bodyText.copyWith(
          color: AppColorTheme().titleTextColor
        ),),
         Text(description, style: AppTextTheme().bodyText.copyWith(
          color: AppColorTheme().subTitleTextColor
        ),),
      ],
    );
  }
}