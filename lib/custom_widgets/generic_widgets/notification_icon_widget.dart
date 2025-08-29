part of './generic_widgets.dart';

class NotificationIconWidget extends StatelessWidget {
  const NotificationIconWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
            onPressed: () {
              context.pushPage(NotificationView());
            },
            icon: SvgPicture.asset(AppIcons.notificationIcon),
          );
  }
}