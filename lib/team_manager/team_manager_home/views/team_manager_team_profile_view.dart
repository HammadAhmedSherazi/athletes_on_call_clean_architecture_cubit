part of './views.dart';

class TeamManagerTeamProfileView extends StatefulWidget {
  final bool isView;
  const TeamManagerTeamProfileView({super.key, this.isView = false});

  @override
  State<TeamManagerTeamProfileView> createState() =>
      _TeamManagerTeamProfileViewState();
}

class _TeamManagerTeamProfileViewState
    extends State<TeamManagerTeamProfileView> {
  final List<Map<String, dynamic>> playerInfo = [
    {
      "icon": AppIcons.radiusIcon,
      "label": "Forest Hills, Queens, NY 11375 90900",
    },
    {"icon": AppIcons.baseBallIcon, "label": "Baseball"},
    {"icon": AppIcons.locationIcon, "label": "50 meter radius"},
    {"icon": AppIcons.peopleTeamIcon, "label": "Downtown Thunderhawks"},

    // Optional extra:
    // {"icon": Icons.link, "label": "Parent Linked"},
  ];
  final List<GameModel> upcomingGames = [
    GameModel(
      gameType: "Baseball",
      category: "U-18",
      title: "Yankees vs Red Sox",
      place: "Yankee Stadium",
      date: DateTime(2025, 7, 12, 19, 30),
      image:
          "https://www.si.com/.image/t_share/MTk2ODUyMzIzNzc4MDQ0OTkw/mlb_white_sox_gettyimages-1325614881-1.jpg",
    ),
    GameModel(
      gameType: "Baseball",
      category: "U-14",
      title: "Junior League Finals",
      place: "LA",
      date: DateTime(2025, 7, 14, 15, 00),
      image:
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS6K11kHjRG1yypYiuQQ56dPVzlUmILiySYuw&s",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return CustomScreenTemplateWidget(
      title: "Team Profile",
      child: ListView(
        padding: AppTheme().pagePadding.copyWith(bottom: 100),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: Column(
                children: [
                  Center(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      spacing: 10,
                      children: [
                        Stack(
                          alignment: Alignment.center,
                          clipBehavior: Clip.none,
                          children: [
                            Container(
                              height: 108,
                              width: 108,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                image: DecorationImage(
                                  image: NetworkImage(AppImages.teamLogoIcon),
                                ),
                                border: Border.all(
                                  width: 4,
                                  color: AppColorTheme().secondary.withValues(
                                    alpha: 0.8,
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              bottom: -0,
                              child: Container(
                                height: 15,
                                alignment: Alignment.center,
                                padding: EdgeInsets.symmetric(horizontal: 10),
                                decoration: BoxDecoration(
                                  color: AppColorTheme().primary,
                                  borderRadius: BorderRadius.horizontal(
                                    left: Radius.circular(25),
                                    right: Radius.circular(25),
                                  ),
                                ),
                                child: Text(
                                  "Team",
                                  style: AppTextTheme().lightText.copyWith(
                                    color: AppColorTheme().white,
                                    fontSize: 10,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                        Text(
                          "Downtown Thunderhawks",
                          style: AppTextTheme().bodyText,
                        ),
                      ],
                    ),
                  ),
                  GridView.builder(
                    itemCount: playerInfo.length,
                    padding: EdgeInsets.zero,
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2, // Two columns
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 2,
                          childAspectRatio: 3, // Width : Height ratio
                        ),
                    itemBuilder: (context, index) {
                      final item = playerInfo[index];
                      return Row(
                        spacing: 6,
                        children: [
                          SvgPicture.asset(item['icon']),
                          Expanded(
                            child: Text(
                              item['label'],
                              maxLines: 2,
                              style: AppTextTheme().bodyText,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          if (item['label'] == "Parent Linked")
                            Row(
                              children: [
                                Icon(Icons.check_circle, size: 20),
                                20.w,
                              ],
                            ),
                        ],
                      );
                    },
                  ),
                  10.h,
                  CustomElevatedButton(
                    height: 40,
                    padding: EdgeInsets.zero,
                    title: widget.isView ? "Message" : "Edit",
                    buttonColor: AppColorTheme().primary,
                  ),
                ],
              ),
            ),
          ),
          16.h,
          SubTitleTextWidget(title: "Game Officials"),
          7.h,

          DetailCardWidget(
            title: 'Team Manager',
            subtitle: 'Albert',
            imageUrl:
                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTdlXsvIvD0OE0jqlmXXIKvvSQe0fYvlXt_Vw&s',
            onTap: () {},
          ),
          10.h,
          DetailCardWidget(
            title: 'Coach',
            subtitle: 'John Peter',
            imageUrl:
                'https://www.cjonline.com/gcdn/presto/2022/06/15/NTCJ/9da8184b-9e75-40e1-af1c-972d4a9f3d7d-IMG_0387.jpg?width=1200&disable=upscale&format=pjpg&auto=webp',
            onTap: () {},
          ),
          16.h,
          SubTitleTextWidget(title: "Upcoming Matches"),
          7.h,
          ListView.separated(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            padding: EdgeInsets.symmetric(vertical: 10),
            itemBuilder: (context, index) {
              final game = upcomingGames[index];
              return GameDetailCardWidget(item: game);
            },
            separatorBuilder:
                (context, index) =>
                    Padding(padding: EdgeInsets.symmetric(vertical: 15), child: Divider(),),
            itemCount: upcomingGames.length,
          ),
        ],
      ),
    );
  }
}
