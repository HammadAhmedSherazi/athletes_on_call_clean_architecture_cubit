part of './views.dart';

class PlayerHomeView extends StatelessWidget {
  const PlayerHomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final role = context.read<AuthenticationCubit>().state.selectedRole;
    final List<StatsDataModel> stats = [
      StatsDataModel(title: "Confirmed Status", stats: "3"),
      StatsDataModel(title: "Pending Approvals", stats: "1"),
      StatsDataModel(title: "Fill-In Games", stats: "1"),
    ];
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 90,
        backgroundColor: AppColorTheme().primary,
        leadingWidth: context.mWidth * 0.18,

        leading: GestureDetector(
          onTap: (){
            context.pushPage(PlayerSettingView());
          },
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              20.w,
              UserProfileImageWidget(imageUrl: AppImages.userImage,radius: 25,)
              
            ],
          ),
        ),
        centerTitle: false,
        title: GestureDetector(
          onTap: (){
            context.pushPage(PlayerSettingView());
          },
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "John Doe",
                style: AppTextTheme().subHeadingText.copyWith(
                  color: AppColorTheme().white,
                ),
              ),
              Text(
                "Baseball Player",
                style: AppTextTheme().bodyText.copyWith(
                  color: AppColorTheme().white.withValues(alpha: 0.6),
                ),
              ),
            ],
          ),
        ),
        actions: [
          NotificationIconWidget()
        ],
      ),

      body: ListView(
        padding: AppTheme().pagePadding,
        children: [
          TitleHeadingWidget(title: "Upcoming Session",),
         
          
          SizedBox(
            height: 250,
            width: double.infinity,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(vertical: 20),
              itemBuilder:
                  (context, index) => GestureDetector(
                    onTap: (){
                      context.pushPage(GameDetailView());
                    },
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          ImageNetworkWidget(
                            width: context.mWidth * 0.65,
                            height: double.infinity,
                            imageUrl: 'https://lirp.cdn-website.com/c70d7c4a/dms3rep/multi/opt/New_Yankee_Stadium_panorama-1920w.jpg?dm-skip-opt=true',
                          ),
                          Container(
                            width: context.mWidth * 0.65,
                            height: double.infinity,
                            decoration: BoxDecoration(
                             
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                stops: [0.5, 0.98],
                                colors: [
                                  const Color.fromRGBO(
                                    13,
                                    36,
                                    74,
                                    0.0,
                                  ), // 0.05, 0.14, 0.29 with opacity 0
                                  const Color.fromRGBO(
                                    8,
                                    36,
                                    74,
                                    1.0,
                                  ), // 0.03, 0.14, 0.29 full opacity
                                ],
                              ),
                            ),
                          ),
                          Container(
                            width: context.mWidth * 0.65,
                            height: double.infinity,
                            padding: EdgeInsets.all(18),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Baseball Practice", style: AppTextTheme().subHeadingText.copyWith(
                                  color: AppColorTheme().white,
                                  
                                  fontSize: 16
                                ), maxLines: 1, overflow: TextOverflow.ellipsis,),
                                 Text("Baseball Practice", style: AppTextTheme().bodyText.copyWith(
                                  color: AppColorTheme().white.withValues(alpha: 0.6),
                                  
                                  
                                ), maxLines: 1, overflow: TextOverflow.ellipsis,),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              separatorBuilder: (context, index) => 10.w,
              itemCount: 3,
            ),
          ),
          if(role == AuthRole.player18OrOver)...[
            Row(
              spacing: 16,
              children: [
                Expanded(child: StatsCardWidget(
                  data: stats[0],
                )),
                Expanded(child: StatsCardWidget(
                  data: stats[1],
                )),
              ],
            ),
            16.h,
            StatsCardWidget(data: stats[2]),
            16.h,
            CustomElevatedButton(
              title: "View Fill-In Opportunities",
            ),
            16.h,
          ],
          // TitleHeadingWidget(title: "New Games Invite", onTap: (){}, showSeeAll: true,),
          // ListView.separated(
          //   physics: NeverScrollableScrollPhysics(),
          //   padding: EdgeInsets.symmetric(vertical: 15),
          //   itemBuilder:
          //       (context, index) => ListTile(
          //         //  horizontalTitleGap: 0.2,
          //         contentPadding: EdgeInsets.zero,
          //         leading: CircleAvatar(
          //           radius: 30,
          //           backgroundColor: AppColorTheme().primary,
          //         ),
          //         title: Text("Game with the Eagles"),
          //         subtitle: Text("Basketball"),
          //         subtitleTextStyle: TextStyle(
          //           color: AppColorTheme().subTitleTextColor,
          //         ),
          //         trailing: Row(
          //           mainAxisSize: MainAxisSize.min,
          //           children: [
          //             CustomElevatedButton(
          //               height: 32,
          //               title: "View",
          //               fontColor: AppColorTheme().primary,
          //               buttonColor: AppColorTheme().secondarButtonColor,

          //               padding: EdgeInsets.symmetric(
          //                 vertical: 5,
          //                 horizontal: 20,
          //               ),
          //             ),
          //           ],
          //         ),
          //       ),
          //   separatorBuilder: (context, index) => 10.h,
          //   itemCount: 2,
          //   shrinkWrap: true,
          // ),
          
          TitleHeadingWidget(title: "Status", onTap: (){}, showSeeAll: true,),
           ListView.separated(
            padding: EdgeInsets.symmetric(vertical: 15),
            physics: NeverScrollableScrollPhysics(),
            itemBuilder:
                (context, index) => ListTile(
                  //  horizontalTitleGap: 0.2,
                  onTap: (){
                    context.pushPage(PendingApprovalsView());
                  },
                  contentPadding: EdgeInsets.zero,
                  leading: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: AppColorTheme().secondarButtonColor,
                    ),
                    child: Icon(Icons.access_time),
                  ),
                  title: Text("Awaiting Parent Approval"),

                  trailing: Icon(Icons.arrow_forward_ios, size: 20),
                ),
            separatorBuilder: (context, index) => 10.h,
            itemCount: 2,
            shrinkWrap: true,
          ),
          if(role == AuthRole.player18OrOver)...[
            16.h,
             TitleHeadingWidget(title: "Subscription Status", onTap: (){}, showSeeAll: false,),
          ListTile(
                  //  horizontalTitleGap: 0.2,
                  onTap: (){
                    context.pushPage(PendingApprovalsView());
                  },
                  contentPadding: EdgeInsets.zero,
                  leading: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: AppColorTheme().secondarButtonColor,
                    ),
                    child: Icon(Icons.star_border_rounded, size: 30,),
                  ),
                  title: Text("Premium Plan"),
                  subtitle: Text("Expires on 08/15/2024"),
                  subtitleTextStyle: AppTextTheme().bodyText.copyWith(
                    color: AppColorTheme().subTitleTextColor
                  ),

                  
                )
          ]
        ],
      ),
    );
  }
}

class StatsCardWidget extends StatelessWidget {
  final StatsDataModel data;
  const StatsCardWidget({
    super.key,
    required this.data
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 112,
      padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        border: Border.all(
          color: Color(0xffDEE0E3)
        ),
        borderRadius: BorderRadius.circular(8)
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(data.title, style: AppTextTheme().bodyText,maxLines: 1, overflow: TextOverflow.ellipsis,),
          Text(data.stats, style: AppTextTheme().subHeadingText.copyWith(
            fontSize: 24
          ),)
        ],
      ),
    );
  }
}
