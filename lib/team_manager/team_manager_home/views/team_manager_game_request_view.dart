part of './views.dart';

class TeamManagerGameRequestView extends StatefulWidget {
  const TeamManagerGameRequestView({super.key});

  @override
  State<TeamManagerGameRequestView> createState() =>
      _TeamManagerGameRequestViewState();
}

class _TeamManagerGameRequestViewState
    extends State<TeamManagerGameRequestView> {
  final List<StatsDataModel> gameStats = [
    StatsDataModel(title: "Listing Type", stats: "League"),
    StatsDataModel(title: "U-Level", stats: "UG12"),
    StatsDataModel(title: "Sport", stats: "Baseball"),
  ];
  final List<StatsDataModel> statsData = [
    StatsDataModel(title: "Position(s)", stats: "Shortstop"),
    StatsDataModel(title: "Quantity Needed", stats: "1"),
    StatsDataModel(title: "Experience", stats: "2+ Years"),
  ];
  @override
  Widget build(BuildContext context) {
    return CustomScreenTemplateWidget(
      title: "Game Request",
      showBottomButton: true,
      bottomWidget: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomElevatedButton(
            onTap: (){
              context.pushPage(TeamManagerInviteView());
            },
            title: "Invite Players",
          ),
          TextButton(
            style: ButtonStyle(
              padding: WidgetStatePropertyAll(EdgeInsets.zero),
              visualDensity: const VisualDensity(
                vertical: -4.0
              )
            ),
            onPressed: (){

          }, child: Text("Delete Request", style: AppTextTheme().bodyText.copyWith(
            decoration: TextDecoration.underline
          ),))
        ],
      ),
      child: ListView(
        padding: AppTheme().pagePadding.copyWith(
          bottom: 150
        ),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: ImageNetworkWidget(
              imageUrl:
                  'https://lirp.cdn-website.com/c70d7c4a/dms3rep/multi/opt/New_Yankee_Stadium_panorama-1920w.jpg?dm-skip-opt=true',
              height: 201,
            ),
          ),
          10.h,
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              CustomElevatedButton(
                height: 30,
                buttonColor: AppColorTheme().primary,
                padding: EdgeInsets.symmetric(
                  vertical: 0,
                  horizontal: 10
                ),
                title: "Edit Fill-in Request",
                materialIcon: Icons.edit,
              )
            ],
          ),
          10.h,
          SmallTitleTextWidget(title: "UG12 Baseball – vs Wildcats"),
          7.h,
          Text(
            "Saturday, June 15 – 3:00 PM",
            style: AppTextTheme().bodyText.copyWith(
              color: AppColorTheme().subTitleTextColor,
            ),
          ),
          7.h,
          Text(
            "Riverside Stadium, NY",
            style: AppTextTheme().bodyText.copyWith(
              color: AppColorTheme().subTitleTextColor,
            ),
          ),
          10.h,
          SmallTitleTextWidget(title: "Notes"),
          7.h,
          Text(
            "Need strong arm for shortstop. Team is light on defense this week.",
            style: AppTextTheme().bodyText.copyWith(
              color: AppColorTheme().subTitleTextColor,
            ),
          ),
          Row(
            spacing: 20,
            children: List.generate(gameStats.length, (index) {
              final stats = gameStats[index];
              return Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 20),
                  margin: EdgeInsets.symmetric(vertical: 20),
                  decoration: BoxDecoration(
                    border: Border(
                      top: BorderSide(
                        color: AppColorTheme().black.withValues(alpha: 0.3),
                      ),
                      bottom: BorderSide(
                        color: AppColorTheme().black.withValues(alpha: 0.3),
                      ),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        stats.title,
                        style: AppTextTheme().bodyText.copyWith(
                          color: AppColorTheme().black.withValues(alpha: 0.4),
                        ),
                      ),
                      Text(
                        stats.stats,
                        style: AppTextTheme().bodyText.copyWith(
                          color: AppColorTheme().black,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
          Row(
            spacing: 10,
            children: List.generate(gameStats.length, (index) {
              final stats = statsData[index];
              return Expanded(
                child: Container(
                  margin: EdgeInsets.symmetric(vertical: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        stats.title,
                        style: AppTextTheme().bodyText.copyWith(
                          color: AppColorTheme().black.withValues(alpha: 0.4),
                        ),
                      ),
                      Text(
                        stats.stats,
                        style: AppTextTheme().bodyText.copyWith(
                          color: AppColorTheme().black,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
          10.h,
          SmallTitleTextWidget(title: "Player Applications (1)"),
          Card(
            margin: EdgeInsets.only(
              bottom: 10
            ),
            child: ListTile(
              leading: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColorTheme().secondary
                  )
                ),
                child: UserProfileImageWidget(imageUrl: AppImages.userImage)),
              horizontalTitleGap: 10,
              title: Text("John Adams"),
              subtitle: Text("Baseball · League Game"),
              subtitleTextStyle: AppTextTheme().bodyText.copyWith(
                color: AppColorTheme().black.withValues(alpha: 0.4)
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CustomElevatedButton(
                    onTap: (){
                      context.pushPage(PlayerProfileView(
                        isView: true,
                        bottomWidget: Row(
                          spacing: 10,
                          children: [
                            Expanded(child: CustomOutlineButton(
                              height: 44,
                              borderColor: AppColorTheme().secondary,
                              padding: EdgeInsets.zero,
                              fontColor: AppColorTheme().secondary,
                              title: "Reject Player",
                            )),
                            Expanded(child: CustomElevatedButton(
                               height: 44,
                               buttonColor: AppColorTheme().primary,
                               padding: EdgeInsets.zero,
                              title: "Approve Player",
                            ))
                          ],
                        ),
                      ));
                    },
                    height: 30,
                    title: "View Details",
                    buttonColor: AppColorTheme().primary,
                    padding: EdgeInsets.symmetric(
                      horizontal: 10
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
