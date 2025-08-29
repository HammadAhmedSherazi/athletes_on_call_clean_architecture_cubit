part of './views.dart';

class TeamManagerHomeView extends StatefulWidget {
  const TeamManagerHomeView({super.key});

  @override
  State<TeamManagerHomeView> createState() => _TeamManagerHomeViewState();
}

class _TeamManagerHomeViewState extends State<TeamManagerHomeView> {
   final List<StatsDataModel> stats = [
      StatsDataModel(title: "Total Players", stats: "18"),
      StatsDataModel(title: "Fill-Ins Needed", stats: "2"),
      StatsDataModel(title: "Pending Approval", stats: "1"),
    ];
  final List<RequestDataModel> demoRequests = [
  RequestDataModel(title: "Player Fill-In", status: "Awaiting Approval"),
  RequestDataModel(title: "Umpire Request", status: "Confirmed"),
  RequestDataModel(title: "New Join Request", status: "Pending"),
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
  @override
  Widget build(BuildContext context) {
    

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 90,
        backgroundColor: AppColorTheme().primary,
        leadingWidth: context.mWidth * 0.18,

        leading: GestureDetector(
          onTap: (){
             context.pushPage(TeamManagerSettingView());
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
            context.pushPage(TeamManagerSettingView());
          },
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                spacing: 5,
                children: [
                  Text(
                    "Ben Jackson",
                    style: AppTextTheme().subHeadingText.copyWith(
                      color: AppColorTheme().white,
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      color: Color(0xffd9d9d9b2).withValues(alpha: 0.7)
                    ),
                    child: Row(
                      spacing: 5,
                      children: [
                          Text("Upgrade to", style: AppTextTheme().bodyText.copyWith(
                            fontSize: 12,
                            color: AppColorTheme().primary
                          ),),
                          Container(
                            padding: EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              color: AppColorTheme().primary,
                              borderRadius: BorderRadius.circular(3)
                            ),
                            child: Text("Pro", style: AppTextTheme().subHeadingText.copyWith(fontSize: 12, color: AppColorTheme().white),),
                          )
                      ],
                    ),
                  )
                ],
              ),
              Text(
                "Team Manager",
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
          TitleHeadingWidget(title: "Your Team Profile",),
          Card(
            child: ListTile(
              horizontalTitleGap: 10,
              leading: UserProfileImageWidget(imageUrl: AppImages.teamLogoIcon),
              title: Text("Downtown Thunderhawks", style: AppTextTheme().bodyText,),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Affiliation: Lincoln High School', style: AppTextTheme().bodyText.copyWith(
                    color: AppColorTheme().black.withValues(alpha: 0.4)
                  ),),
                  Text('UG10–UG14', style: AppTextTheme().bodyText.copyWith(
                    color: AppColorTheme().black.withValues(alpha: 0.4)
                  ),),
                ],
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CustomElevatedButton(
                    height: 30,
                    onTap: (){
                      context.pushPage(TeamManagerTeamProfileCreationView());
                    },
                    buttonColor: AppColorTheme().primary,
                    materialIcon: Icons.edit,
                    padding: EdgeInsets.symmetric(
                      vertical: 0,
                      horizontal: 10
                    ),
                    
                    title: "Edit",
                  )
                ],
              ),
            ),
          ),
          16.h,
          TitleHeadingWidget(title: "Upcoming Games",),
         
          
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
                                 Text("vs Thunderhawks", style: AppTextTheme().subHeadingText.copyWith(
                                  color: AppColorTheme().white,
                                  
                                  fontSize: 16
                                ), maxLines: 1, overflow: TextOverflow.ellipsis,),
                                 Text("Tomorrow, 10:00 AM", style: AppTextTheme().bodyText.copyWith(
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
          TitleHeadingWidget(title: "Roster Summary", showSeeAll: true, onTap: (){
            context.pushPage(TeamRoasterView());
          },),
          10.h,
        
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
              onTap: (){
                context.pushPage(TeamManagerCreateFillRequestView());
              },
              title: "Create Fill In Request",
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
            context.pushPage(TeamRequestView());
          }, showSeeAll: true,),
           ListView.separated(
            padding: EdgeInsets.symmetric(vertical: 15),
            physics: NeverScrollableScrollPhysics(),
            itemBuilder:
                (context, index) {
                  final request = demoRequests[index];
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
                  subtitle: Text(request.status, style: AppTextTheme().lightText.copyWith(
                    color: request.status == "Confirmed" ? Color(0xff3D7E00) : null
                  ),),
                  
                
                  
                );
                },
            separatorBuilder: (context, index) => 10.h,
            itemCount: demoRequests.length,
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