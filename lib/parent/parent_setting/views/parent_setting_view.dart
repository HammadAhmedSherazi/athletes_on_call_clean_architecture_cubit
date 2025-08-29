part of 'views.dart';

class ParentSettingView extends StatefulWidget {
  const ParentSettingView({super.key});

  @override
  State<ParentSettingView> createState() => _ParentSettingViewState();
}

class _ParentSettingViewState extends State<ParentSettingView> {
  late final List<SettingDataModel> activities;
  late final List<SettingDataModel> supports;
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
  void didChangeDependencies() {
    activities = [
      SettingDataModel(title: "Request & Approvals", onTap: () {
        context.pushPage(CoachRequestView());
      }),
      SettingDataModel(title: "Message Requests", onTap: () {
        context.pushPage(ParentMessageRequest());
      }),
      SettingDataModel(title: "Game History", onTap: () {
         context.pushPage(PlayerGameHistory());
      }),
    ];
    supports = [
      SettingDataModel(title: 'Privacy Policy', onTap: () {
        context.pushPage(PrivacyPolicyView());
      }),
      SettingDataModel(title: "Terms & Conditions", onTap: () {
        context.pushPage(TermConditionView());
      }),
      SettingDataModel(title: "Delete My Account", onTap: () {}),
    ];
    super.didChangeDependencies();
  }
 
  @override
  Widget build(BuildContext context) {
   
    
    return CustomScreenTemplateWidget(
      title: "Settings",
      showBottomButton: true,
      bottomWidget: CustomElevatedButton(
        radius: 8,
        onTap: (){
          context.pushReplacementPage(SelectRoleView());
        },
        title: "Log Out",
        buttonColor: AppColorTheme().primary,
      ),
      child: ListView(
        padding: AppTheme().pagePadding.copyWith(
          bottom: 100
        ),
        children: [
          Text(
            "My Account",
            style: AppTextTheme().lightText.copyWith(
              color: AppColorTheme().subTitleTextColor,
            ),
          ),
          3.h,
          Card(
            color: Color(0xffF6F6F6),
            child: ListTile(
              onTap: (){
                context.pushPage(PlayerProfileView());
              },
              contentPadding: EdgeInsets.symmetric(horizontal: 10),
              leading: Container(
                padding: EdgeInsets.all(2),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColorTheme().secondary.withValues(alpha: 0.8),
                ),
                child: UserProfileImageWidget(
                  imageUrl: AppImages.userImage,
                  radius: 24,
                ),
              ),
              title: Text("John Deo"),
              titleTextStyle: AppTextTheme().bodyText.copyWith(
                color: AppColorTheme().black,
                fontSize: 16,
              ),
              subtitle: Text("Green Garden"),
              subtitleTextStyle: AppTextTheme().lightText.copyWith(
                color: AppColorTheme().subTitleTextColor,
              ),
              trailing: Row(
                spacing: 5,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text("Manage", style: AppTextTheme().bodyText),
                  Icon(Icons.arrow_forward_ios, size: 12),
                ],
              ),
            ),
          ),
          10.h,
           Text(
            "My Children",
            style: AppTextTheme().lightText.copyWith(
              color: AppColorTheme().subTitleTextColor,
            ),
          ),
          3.h,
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
        
          10.h,
          
                  Text(
            "My Activity",
            style: AppTextTheme().lightText.copyWith(
              color: AppColorTheme().subTitleTextColor,
            ),
          ),
          3.h,
          ...List.generate(activities.length, (index) {
            final item = activities[index];
            return ListTile(
              onTap: item.onTap,
              visualDensity: VisualDensity(
                vertical: -3.0
              ),
            contentPadding: EdgeInsets.symmetric(horizontal: 0),
            title: Text(item.title),
            titleTextStyle: AppTextTheme().bodyText.copyWith(
              color: AppColorTheme().black,
              fontSize: 16,
            ),
            trailing: Icon(Icons.arrow_forward_ios, size: 12),
          );
          },),
           10.h,
          Text(
            "Legal & Support",
            style: AppTextTheme().lightText.copyWith(
              color: AppColorTheme().subTitleTextColor,
            ),
          ),
          3.h,
          ...List.generate(supports.length, (index) {
            final item = supports[index];
            return ListTile(
              onTap: item.onTap,
               visualDensity: VisualDensity(
                vertical: -3.0
              ),
            contentPadding: EdgeInsets.symmetric(horizontal: 0,),
            title: Text(item.title),
            titleTextStyle: AppTextTheme().bodyText.copyWith(
              color: AppColorTheme().black,
              fontSize: 16,
            ),
            trailing: Icon(Icons.arrow_forward_ios, size: 12),
          );
          },)
        ],
      ),
    );
  }
}
