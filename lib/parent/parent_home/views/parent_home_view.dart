part of 'views.dart';


class ParentHomeView extends StatelessWidget {
  const ParentHomeView({super.key});

  @override
  Widget build(BuildContext context) {
    
    final List<StatsDataModel> stats = [
      StatsDataModel(title: "Confirmed Status", stats: "3"),
      StatsDataModel(title: "Pending Approvals", stats: "1"),
      StatsDataModel(title: "Fill-In Games", stats: "1"),
    ];
  final List<CoachRequestDataModel> demoCoachRequests = [
  CoachRequestDataModel(
    title: 'Coach Rachel requested a training session.',
    image: 'https://example.com/session.jpg',
    gameType: 'Baseball',
    playerCategory: '14U',
    location: '123 Main Street, NY',
    date: DateTime(2025, 6, 25, 17, 0),
    coachName: 'Rachel',
    coachImage: 'https://example.com/coach_rachel.jpg',
    isConfirmed: false,
  ),
  CoachRequestDataModel(
    title: 'Fill-In Game Confirmed for Ethan – vs Wildcats',
    image: 'https://example.com/game.jpg',
    gameType: 'Baseball',
    playerCategory: '14U',
    location: '123 Main Street, NY',
    date: DateTime(2025, 6, 28, 15, 0),
    coachName: 'Rachel',
    coachImage: 'https://example.com/coach_rachel.jpg',
    isConfirmed: true,
  ),
  CoachRequestDataModel(
    title: 'Coach Mia scheduled a pitching clinic.',
    image: 'https://example.com/clinic.jpg',
    gameType: 'Softball',
    playerCategory: '16U',
    location: '456 Elm Avenue, LA',
    date: DateTime(2025, 6, 30, 10, 30),
    coachName: 'Mia',
    coachImage: 'https://example.com/coach_mia.jpg',
    isConfirmed: true,
  ),
];
  final List<ChildrenProfileModelData> demoChildrenProfileModelDatas = [
  ChildrenProfileModelData(
    name: "Ethan Jenkins",
    category: "UG14",
    gameType: "Baseball",
    image: "https://randomuser.me/api/portraits/men/10.jpg",
  ),
  ChildrenProfileModelData(
    name: "Sophia Lee",
    category: "UG12",
    gameType: "Softball",
    image: "https://randomuser.me/api/portraits/women/21.jpg",
  ),
  ChildrenProfileModelData(
    name: "Liam Khan",
    category: "UG16",
    gameType: "Baseball",
    image: "https://randomuser.me/api/portraits/men/15.jpg",
  ),
];

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 90,
        backgroundColor: AppColorTheme().primary,
        leadingWidth: context.mWidth * 0.18,

        leading: GestureDetector(
          onTap: (){
             context.pushPage(ParentSettingView());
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
            context.pushPage(ParentSettingView());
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
          TitleHeadingWidget(title: "Your Children",),
          ListView.separated(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            padding: EdgeInsets.symmetric(
              vertical: 10
            ),
            itemBuilder: (context,index) {
            final profile = demoChildrenProfileModelDatas[index];
            return ChildrenProfileWidget(profile: profile);
          }, separatorBuilder: (context,index)=> 5.h, itemCount: demoChildrenProfileModelDatas.length),
          TitleHeadingWidget(title: "Upcoming Activities",),
         
          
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
                                Text("For: Emily Jenkins", style: AppTextTheme().bodyText.copyWith(
                                  color: AppColorTheme().white.withValues(alpha: 0.6),
                                  
                                  
                                ), maxLines: 1, overflow: TextOverflow.ellipsis,),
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
            Text("Find new game or session opportunities for your children", style: AppTextTheme().lightText.copyWith(
              fontSize: 12,
              
              color: AppColorTheme().black.withValues(alpha: 0.4)
            ), textAlign: TextAlign.center,),
            16.h,
            CustomElevatedButton(
              title: "View Fill-In Opportunities",
            ),
            16.h,
     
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
          
          TitleHeadingWidget(title: "Requests & Approvals", onTap: (){
            context.pushPage(CoachRequestView());
          }, showSeeAll: true,),
           ListView.separated(
            padding: EdgeInsets.symmetric(vertical: 15),
            physics: NeverScrollableScrollPhysics(),
            itemBuilder:
                (context, index) {
                  final request = demoCoachRequests[index];
                  return ListTile(
                  //  horizontalTitleGap: 0.2,
                  onTap: (){
                    context.pushPage(PendingApprovalsView());
                  },
                  contentPadding: EdgeInsets.zero,
                  leading: Container(
                    width: 48,
                    height: 48,
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: AppColorTheme().secondarButtonColor,
                    ),
                    child: SvgPicture.asset(AppIcons.navGameIcon, colorFilter: ColorFilter.mode(Colors.black, BlendMode.srcIn),),
                  ),
                  title: Text(request.title),
                  subtitle: Text(Helpers.formatDateTime(request.date)),
                
                  
                );
                },
            separatorBuilder: (context, index) => 10.h,
            itemCount: demoCoachRequests.length,
            shrinkWrap: true,
          ),
          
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
       
        ],
      ),
    );
  
  }
}

class ChildrenProfileWidget extends StatelessWidget {
  const ChildrenProfileWidget({
    super.key,
    required this.profile,
  });

  final ChildrenProfileModelData profile;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: UserProfileImageWidget(imageUrl: profile.image),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(profile.name, style: AppTextTheme().bodyText,),
            Text("Sport: ${profile.gameType}", style: AppTextTheme().bodyText.copyWith(
              color: AppColorTheme().black.withValues(alpha: 0.4)
            ),),
             Text("U-Level: ${profile.category}", style: AppTextTheme().bodyText.copyWith(
              color: AppColorTheme().black.withValues(alpha: 0.4)
            ),),
    
          ],
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomElevatedButton(
              height: 34 ,
              onTap: (){
                context.pushPage(PlayerProfileView(isView: true,bottomWidget: CustomElevatedButton(
                  title: "View Requests",
                ),));
              },
              padding: EdgeInsets.symmetric(
                vertical: 0,
                horizontal: 15
              ),
              materialIcon: Icons.visibility,
              title: "View",
              buttonColor: AppColorTheme().primary,
            )
          ],
        ),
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
