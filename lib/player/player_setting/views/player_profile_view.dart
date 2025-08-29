part of 'views.dart';

class PlayerProfileView extends StatefulWidget {
  final bool isView;
  final Widget ? bottomWidget;
  const PlayerProfileView({super.key, this.isView = false,this.bottomWidget});

  @override
  State<PlayerProfileView> createState() => _PlayerProfileViewState();
}

class _PlayerProfileViewState extends State<PlayerProfileView> {
  final List<Map<String, dynamic>> playerInfo = [
    {"icon": AppIcons.baseBallIcon, "label": "Baseball"},
    {"icon": AppIcons.ageIcon, "label": "Age: 14"},
    {"icon": AppIcons.positionIcon, "label": "Pitcher, Shortstop"},
    {"icon": AppIcons.teamIcon, "label": "Downtown Thunderhawks"},
    {"icon": AppIcons.schoolPlaceIcon, "label": "Roosevelt Middle School"},
    {"icon": AppIcons.parentIcon, "label": "Parent Linked"},
    // Optional extra:
    // {"icon": Icons.link, "label": "Parent Linked"},
  ];
  @override
  Widget build(BuildContext context) {
    return CustomScreenTemplateWidget(
      title: "Player Profile",
      bottomWidget: widget.bottomWidget,
      showBottomButton: widget.bottomWidget != null,
      child: ListView(
        padding: AppTheme().pagePadding.copyWith(
          bottom: 100
        ),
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
                                  "UG 14",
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
                    title: widget.isView? "Message" :"Edit",
                    buttonColor: AppColorTheme().primary,
                  ),
                ],
              ),
            ),
          ),
          24.h,
          Card(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: Column(
                spacing: 10,
                children: [
                  Row(
                    spacing: 5,
                    children: [
                      Icon(Icons.event_available),
                      Text(
                        "Availability Calendar",
                        style: AppTextTheme().bodyText.copyWith(
                          color: AppColorTheme().primary,
                        ),
                      ),
                    ],
                  ),
                  ScheduleGameCardWidget(),
                  ScheduleGameCardWidget(),
                  Row(
                    spacing: 5,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        "View Availability Calendar",
                        style: AppTextTheme().bodyText,
                      ),
                      Icon(Icons.arrow_forward),
                    ],
                  ),
                ],
              ),
            ),
          ),
          24.h,
          Card(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: Column(
                spacing: 10,
                children: [
                  Row(
                    spacing: 5,
                    children: [
                      Icon(Icons.badge),
                      Text(
                        "Player Information",
                        style: AppTextTheme().bodyText.copyWith(
                          color: AppColorTheme().primary,
                        ),
                      ),
                    ],
                  ),
                   GridView.builder(
                    itemCount: 4,
                    padding: EdgeInsets.zero,
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2, // Two columns
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                          childAspectRatio: 3, // Width : Height ratio
                        ),
                    itemBuilder: (context, index) {
                     
                      return Container(
                        width: double.infinity,
                        height: double.infinity,
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: Color(0xffF5F5F5)
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Date Of Birth:', style: AppTextTheme().bodyText.copyWith(
                              color: AppColorTheme().black.withValues(alpha: 0.4)
                            ),),
                            Text('June 14, 2011', style: AppTextTheme().bodyText.copyWith(
                              color: AppColorTheme().black.withValues(alpha: 0.6)
                            ),),
                          ],
                        ),
                      );
                    },
                  ),
                  Container(
                        width: double.infinity,
                       
                       
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: Color(0xffFEFCE8),
                          border: Border.all(
                            color: Color(0xffFEF08A)
                          )
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('Date Of Birth:', style: AppTextTheme().bodyText.copyWith(
                              color: Color(0xff9f5d0099).withValues(alpha: 0.6)
                            ),),
                            Text('June 14, 2011', style: AppTextTheme().bodyText.copyWith(
                              color: AppColorTheme().black.withValues(alpha: 0.6)
                            ),),
                          ],
                        ),
                      )
                 
                ],
              ),
            ),
          ),
          24.h,
          Card(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: Column(
                children: [
                  Row(
                    spacing: 5,
                    children: [
                      Icon(Icons.badge),
                      Text(
                        "Media & Certificates",
                        style: AppTextTheme().bodyText.copyWith(
                          color: AppColorTheme().primary,
                        ),
                      ),
                    ],
                  ),
                 Container(
                  padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: Color(0xffF5F5F5)
                        ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 5  ,
                  children: [
                    Container(
                      width: double.infinity,
                      height: 113,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        image: DecorationImage(image: NetworkImage("https://fiverr-res.cloudinary.com/images/t_smartwm/t_main1,q_auto,f_auto,q_auto,f_auto/v1/attachments/delivery/asset/ae1bb66a02d89dcccd8fa07de69c0401-1719715157/How%20Good%20is%20Bo%20Jackson%20Actually%20rev/design-youtube-thumbnail-for-baseball-or-mlb-channel.jpg"), fit: BoxFit.cover)
                      ),
                    ),
                    Text("John Adams’s 2022 Season Higlight", style: AppTextTheme().bodyText.copyWith(
                      fontSize: 16,color: AppColorTheme().black.withValues(alpha: 0.6)
                    ),)
                  ],
                ),
                 ),
                 CustomElevatedButton(buttonColor: AppColorTheme().primary,title: "View Online Portfolio",),
                 Card(
                  elevation: 0.0,
                  color: Color(0xffF3F7FF),
                  child: ListTile(
                    leading: SvgPicture.asset(AppIcons.badgeIcon),
                    title: Text("Little League Badge"),
                    horizontalTitleGap: 2.3,
                    titleTextStyle: AppTextTheme().bodyText.copyWith(
                      color: AppColorTheme().black,
                      fontSize: 16
                    ),
                    subtitleTextStyle: AppTextTheme().bodyText.copyWith(
                      color: AppColorTheme().black.withValues(alpha: 0.4)
                    ),
                    subtitle: Text("Certificate"),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CustomElevatedButton(
                          title: "View",
                          height: 30,
                          radius: 4,
                          padding: EdgeInsets.symmetric(
                            vertical: 0,
                            horizontal: 10
                          ),
                          fontColor: AppColorTheme().white,
                          buttonColor: AppColorTheme().primary,
                        )
                      ],
                    ),
                  ),
                 )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ScheduleGameCardWidget extends StatelessWidget {
  const ScheduleGameCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Color(0xffF3F7FF),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Base Ball Training with Coach John",
                  maxLines: 2,
                  style: AppTextTheme().bodyText.copyWith(fontSize: 16),
                ),
                Text(
                  "Baseball · UG14 · Tournament",
                  style: AppTextTheme().bodyText.copyWith(
                    color: AppColorTheme().black.withValues(alpha: 0.4),
                  ),
                ),
                Text(
                  "Saturday, June 15 · 3:00 PM",
                  style: AppTextTheme().bodyText.copyWith(
                    color: AppColorTheme().black.withValues(alpha: 0.4),
                  ),
                ),
              ],
            ),
          ),
          Text("• Available", style: AppTextTheme().bodyText),
        ],
      ),
    );
  }
}
