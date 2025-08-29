part of './views.dart';

class PlayerScheduleView extends StatefulWidget {
  const PlayerScheduleView({super.key});

  @override
  State<PlayerScheduleView> createState() => _PlayerScheduleViewState();
}

class _PlayerScheduleViewState extends State<PlayerScheduleView> {
  @override
  Widget build(BuildContext context) {
    final role = context.read<AuthenticationCubit>().state.selectedRole;
    return CustomScreenTemplateWidget(
      title: "Scheduled Games",
      showBackButton: false,
      child: Padding(
        padding: AppTheme().pagePadding,
        child: Column(
          spacing: 20,
          children: [
            if(role == AuthRole.teamManager || role == AuthRole.coach || role == AuthRole.umpire)
             CustomPaint(
            painter: DottedBorderPainter(),
            child: Container(
              height: 82,
              alignment: Alignment.center,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                spacing: 10,
                children: [
                  Icon(
                    Icons.event_note,
                    color: AppColorTheme().black.withValues(alpha: 0.4),
                  ),
                  Text(
                    'Schedule New Session',
                    style: AppTextTheme().bodyText.copyWith(
                      color: AppColorTheme().black.withValues(alpha: 0.4),
                    ),
                  ),
                ],
              ),
            ),
          ),
            CustomTextField(
              prefixIcon: Icon(Icons.calendar_month_outlined),
              hintText: "Select a date",
              readOnly: true,
            ),
            10.h,
            Row(
              spacing: 20,
              children: [
                Text(
                  "9:00 AM",
                  style: AppTextTheme().bodyText.copyWith(
                    color: AppColorTheme().titleTextColor,
                  ),
                ),
                Expanded(
                  child: Stack(
                    alignment: Alignment.center,
                    clipBehavior: Clip.none,
                    children: [
                      Divider(),
                      Card(
                        clipBehavior: Clip.none,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),

                        color: Colors.red,
                        margin: EdgeInsets.only(left: 10, right: 30),
                        child: Container(
                          height: 68,
                          padding: EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          margin: EdgeInsets.only(left: 10),
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.horizontal(
                              right: Radius.circular(8),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("Game 1", style: AppTextTheme().bodyText),
                              Row(
                                spacing: 10,
                                children: [
                                  Expanded(
                                    child: Container(
                                      alignment: Alignment.center,
                                      padding: EdgeInsets.symmetric(
                                        vertical: 6,
                                      ),
                                      decoration: BoxDecoration(
                                        color: AppColorTheme().disableBoxColor,
                                        borderRadius: BorderRadius.horizontal(
                                          right: Radius.circular(13),
                                          left: Radius.circular(13),
                                        ),
                                      ),
                                      child: Text(
                                        "9:00 - 10:00",
                                        style: AppTextTheme().lightText
                                            .copyWith(
                                              color:
                                                  AppColorTheme()
                                                      .subTitleTextColor,
                                              fontSize: 12,
                                            ),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Container(
                                      alignment: Alignment.center,
                                      padding: EdgeInsets.symmetric(
                                        vertical: 5,
                                      ),
                                      decoration: BoxDecoration(
                                        color: AppColorTheme().disableBoxColor,
                                        borderRadius: BorderRadius.horizontal(
                                          right: Radius.circular(13),
                                          left: Radius.circular(13),
                                        ),
                                      ),
                                      child: Text(
                                        "Game",
                                        style: AppTextTheme().lightText
                                            .copyWith(
                                              color:
                                                  AppColorTheme()
                                                      .subTitleTextColor,
                                              fontSize: 12,
                                            ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Row(
              spacing: 20,
              children: [
                Text(
                  "10:00 AM",
                  style: AppTextTheme().bodyText.copyWith(
                    color: AppColorTheme().titleTextColor,
                  ),
                ),
                Expanded(child: Divider()),
              ],
            ),
            Row(
              spacing: 20,
              children: [
                Text(
                  "11:00 AM",
                  style: AppTextTheme().bodyText.copyWith(
                    color: AppColorTheme().titleTextColor,
                  ),
                ),
                Expanded(
                  child: Stack(
                    alignment: Alignment.center,
                    clipBehavior: Clip.none,
                    children: [
                      Divider(),
                      Card(
                        clipBehavior: Clip.none,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),

                        color: AppColorTheme().primary,
                        margin: EdgeInsets.only(left: 10, right: 30),
                        child: Container(
                          height: 68,
                          padding: EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          margin: EdgeInsets.only(left: 10),
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.horizontal(
                              right: Radius.circular(8),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("Game 2", style: AppTextTheme().bodyText),
                              Row(
                                spacing: 10,
                                children: [
                                  Expanded(
                                    child: Container(
                                      alignment: Alignment.center,
                                      padding: EdgeInsets.symmetric(
                                        vertical: 6,
                                      ),
                                      decoration: BoxDecoration(
                                        color: AppColorTheme().disableBoxColor,
                                        borderRadius: BorderRadius.horizontal(
                                          right: Radius.circular(13),
                                          left: Radius.circular(13),
                                        ),
                                      ),
                                      child: Text(
                                        "11:00 - 12:00",
                                        style: AppTextTheme().lightText
                                            .copyWith(
                                              color:
                                                  AppColorTheme()
                                                      .subTitleTextColor,
                                              fontSize: 12,
                                            ),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Container(
                                      alignment: Alignment.center,
                                      padding: EdgeInsets.symmetric(
                                        vertical: 5,
                                      ),
                                      decoration: BoxDecoration(
                                        color: AppColorTheme().disableBoxColor,
                                        borderRadius: BorderRadius.horizontal(
                                          right: Radius.circular(13),
                                          left: Radius.circular(13),
                                        ),
                                      ),
                                      child: Text(
                                        "Training",
                                        style: AppTextTheme().lightText
                                            .copyWith(
                                              color:
                                                  AppColorTheme()
                                                      .subTitleTextColor,
                                              fontSize: 12,
                                            ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Row(
              spacing: 20,
              children: [
                Text(
                  "12:00 AM",
                  style: AppTextTheme().bodyText.copyWith(
                    color: AppColorTheme().titleTextColor,
                  ),
                ),
                Expanded(child: Divider()),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
