part of './views.dart';

class TeamManagerProfileView extends StatefulWidget {
  final bool isView;
  const TeamManagerProfileView({super.key, this.isView = false});

  @override
  State<TeamManagerProfileView> createState() => _TeamManagerProfileViewState();
}

class _TeamManagerProfileViewState extends State<TeamManagerProfileView> {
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
  @override
  Widget build(BuildContext context) {
    final role = context.read<AuthenticationCubit>().state.selectedRole;
    // final title = role == AuthRole.teamManager? "Team Manager": "Coach";
    return CustomScreenTemplateWidget(
      title: "${ApiConfig.userType} Profile",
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
                                  image: NetworkImage(AppImages.userImage),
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
                                  ApiConfig.userType,
                                  style: AppTextTheme().lightText.copyWith(
                                    color: AppColorTheme().white,
                                    fontSize: 10,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                        Text("John Adams", style: AppTextTheme().bodyText),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              height: 25,
                              alignment: Alignment.center,
                              padding: EdgeInsets.symmetric(horizontal: 10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.horizontal(
                                  right: Radius.circular(25),
                                  left: Radius.circular(25),
                                ),
                                color: AppColorTheme().secondary.withValues(
                                  alpha: 0.2,
                                ),
                              ),
                              child: Text(
                                "Your Account",
                                style: AppTextTheme().lightText,
                              ),
                            ),
                          ],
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
                    title: widget.isView ?"Message" : "Edit",
                    buttonColor: AppColorTheme().primary,
                  ),
                ],
              ),
            ),
          ),
          10.h,
          Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: Column(
                spacing: 10,
                children: [
                  Row(
                    spacing: 5,
                    children: [
                      Icon(Icons.event_available),
                      Text(
                        "Availability",
                        style: AppTextTheme().bodyText.copyWith(
                          color: AppColorTheme().primary,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Color(0xffF3F7FF),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Game Date:",
                                style: AppTextTheme().bodyText,
                              ),
                              Text(
                                "Saturday, June 15 · 3:00 PM",
                                style: AppTextTheme().bodyText.copyWith(
                                  color: AppColorTheme().black.withValues(
                                    alpha: 0.4,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Text("• Available", style: AppTextTheme().bodyText),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          10.h,
          Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: Column(
                spacing: 10,
                children: [
                  Row(
                    spacing: 5,
                    children: [
                      SvgPicture.asset(AppIcons.peopleTeamIcon),
                      Text(
                        "Availability",
                        style: AppTextTheme().bodyText.copyWith(
                          color: AppColorTheme().primary,
                        ),
                      ),
                    ],
                  ),
                  Card(
                    color: Color(0xffF6F6F6),
                    child: ListTile(
                      onTap: (){
                        context.pushPage(TeamManagerTeamProfileView());
                      },
                      horizontalTitleGap: 10,
                      leading: UserProfileImageWidget(
                        imageUrl: AppImages.teamLogoIcon,
                      ),
                      title: Text(
                        "Downtown Thunderhawks",
                        style: AppTextTheme().bodyText,
                      ),
                      subtitle: Text(
                        'Green Garden',
                        style: AppTextTheme().bodyText.copyWith(
                          color: AppColorTheme().black.withValues(alpha: 0.4),
                        ),
                      ),
                      trailing: role == AuthRole.teamManager ? Row(
                        spacing: 4,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text("Manage", style: AppTextTheme().bodyText),
                          Icon(Icons.edit_square, size: 18),
                        ],
                      ) : null,
                    ),
                  ),
                ],
              ),
            ),
          ),
          10.h,
          Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: Column(
                spacing: 10,
                children: [
                  Row(
                    spacing: 5,
                    children: [
                       Icon(Icons.badge),
                      Text(
                        "My Players",
                        style: AppTextTheme().bodyText.copyWith(
                          color: AppColorTheme().primary,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    height: 90,
                    alignment: Alignment.center,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Color(0xffF5F5F5),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: 10
                      ),
                      itemBuilder: (context, index)=>Column(
                        spacing: 5,
                      children: [
                        UserProfileImageWidget(imageUrl: AppImages.userImage),
                        Text("John Doe", style: AppTextTheme().bodyText,)
                      ],
                    ), separatorBuilder: (context, index)=>5.w, itemCount: 10,)),
                ],
              ),
            ),
          ),
      
         
        ],
      ),
    );
  }
}
