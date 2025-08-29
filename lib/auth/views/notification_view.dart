part of 'views.dart';

class NotificationView extends StatefulWidget {
  const NotificationView({super.key});

  @override
  State<NotificationView> createState() => _NotificationViewState();
}

class _NotificationViewState extends State<NotificationView> {
  final List<NotificationDataModel> demoNotifications = [
    NotificationDataModel(
      image:
          "https://upload.wikimedia.org/wikipedia/commons/thumb/7/71/Yankee_Stadium_2022.jpg/1280px-Yankee_Stadium_2022.jpg",
      title: "Match Reminder",
      subtitle: "Your game against Red Sox starts in 1 hour.",
      date: DateTime.now().subtract(Duration(hours: 1)),
      userName: "John Doe",
    ),
    NotificationDataModel(
      image:
          "https://upload.wikimedia.org/wikipedia/commons/thumb/3/3c/Fenway_Park%2C_September_2022.jpg/1280px-Fenway_Park%2C_September_2022.jpg",
      title: "Venue Changed",
      subtitle: "Your match venue has been updated.",
      date: DateTime.now().subtract(Duration(hours: 5)),
      userName: "Emily Clark",
    ),
    NotificationDataModel(
      image:
          "https://upload.wikimedia.org/wikipedia/commons/thumb/1/1e/Dodger_Stadium_field_level.jpg/1280px-Dodger_Stadium_field_level.jpg",
      title: "New Game Added",
      subtitle: "A new U-18 match has been added to your schedule.",
      date: DateTime.now().subtract(Duration(days: 1, hours: 2)),
      userName: "David Kim",
    ),
    NotificationDataModel(
      image:
          "https://upload.wikimedia.org/wikipedia/commons/thumb/e/e2/Wrigley_Field_outfield.jpg/1280px-Wrigley_Field_outfield.jpg",
      title: "Team Announcement",
      subtitle: "Your team lineup for the next match is now available.",
      date: DateTime.now().subtract(Duration(days: 1, hours: 6)),
      userName: "Sophia Lee",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return CustomScreenTemplateWidget(
      title: "Notification",
      child: ListView.separated(
        padding: AppTheme().pagePadding,
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemBuilder: (context, index) {
          final item = demoNotifications[index];
          final currentLabel = Helpers.getDateLabel(item.date);

          // Check if we should show the date label
          bool showHeader = true;
          if (index > 0) {
            final previous = demoNotifications[index - 1];
            showHeader = !Helpers.isSameDay(previous.date, item.date);
          }

          return showHeader
              ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 16, bottom: 6),
                    child: SubTitleTextWidget(title: currentLabel),
                  ),
                  NotificationTitleWidget(data: item),
                ],
              )
              : NotificationTitleWidget(data: item);
        },
        separatorBuilder: (context, index) => 5.h,
        itemCount: demoNotifications.length,
      ),
    );
  }
}

class NotificationTitleWidget extends StatelessWidget {
  final NotificationDataModel data;
  const NotificationTitleWidget({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 0, vertical: 10),
      leading: UserProfileImageWidget(imageUrl: data.image, radius: 30),
      title: Text(data.userName, maxLines: 1),
      titleTextStyle: AppTextTheme().bodyText.copyWith(
        fontSize: 16,
        color: AppColorTheme().titleTextColor,
      ),

      subtitle: Column(
        spacing: 1,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          2.h,
          Text(
            data.title,
            maxLines: 1,
            style: AppTextTheme().bodyText.copyWith(
              color: AppColorTheme().subTitleTextColor,
            ),
          ),
          Text.rich(
            style: AppTextTheme().bodyText,
            TextSpan(
              children: [
                TextSpan(text: data.subtitle),
                TextSpan(
                  text: " • ${Helpers.getTimeAgo(data.date)}",
                  style: AppTextTheme().bodyText.copyWith(
                    color: AppColorTheme().subTitleTextColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
