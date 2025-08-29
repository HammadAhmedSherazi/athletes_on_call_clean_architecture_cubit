part of './generic_widgets.dart';
class TitleHeadingWidget extends StatelessWidget {
  final bool showSeeAll;
  final String title;
  final VoidCallback ? onTap;
  const TitleHeadingWidget({super.key, required this.title, this.showSeeAll = false, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: AppTextTheme().subHeadingText.copyWith(
                    fontSize: 22,
                    color: AppColorTheme().titleTextColor,
                  ),
                ),
              ),
              if(showSeeAll)
              TextButton(
                style: ButtonStyle(
                  padding: WidgetStatePropertyAll(EdgeInsets.zero),
                  visualDensity: const VisualDensity(
                    horizontal: -4.0,
                    vertical: -4.0,
                  ),
                ),
                onPressed: onTap,
                child: Text(
                  "See All",
                  style: AppTextTheme().bodyText.copyWith(
                    color: AppColorTheme().grey,
                  ),
                ),
              ),
            ],
          )
         ;
  }
}

class SubTitleTextWidget extends StatelessWidget {
  final String title;
  const SubTitleTextWidget({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
                  title,
                  style: AppTextTheme().subHeadingText.copyWith(
                    fontSize: 16,
                    color: AppColorTheme().titleTextColor,
                  ),
                );
  }
}

class SmallTitleTextWidget extends StatelessWidget {
  final String title;
  const SmallTitleTextWidget({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
                  title,
                  style: AppTextTheme().subHeadingText.copyWith(
                    fontSize: 18,
                    color: AppColorTheme().titleTextColor,
                  ),
                );
  }
}