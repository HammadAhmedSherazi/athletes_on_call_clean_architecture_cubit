part of 'views.dart';

class PlayerSettingView extends StatefulWidget {
  const PlayerSettingView({super.key});

  @override
  State<PlayerSettingView> createState() => _PlayerSettingViewState();
}

class _PlayerSettingViewState extends State<PlayerSettingView> {
  late final List<SettingDataModel> activities;
  late final List<SettingDataModel> supports;
  @override
  void didChangeDependencies() {
    activities = [
      SettingDataModel(title: 'Game History', onTap: () {
        context.pushPage(PlayerGameHistory());
      }),
      SettingDataModel(title: "Requests I've Applied To", onTap: () {
        context.pushPage(PendingApprovalsView());
      }),
      SettingDataModel(title: "Coaches I've Played With", onTap: () {}),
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
    final role = context.read<AuthenticationCubit>().state.selectedRole;
    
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
        padding: AppTheme().pagePadding,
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
          if(role == AuthRole.playerUnder18)...[
              Text(
            "Linked Parent Account",
            style: AppTextTheme().lightText.copyWith(
              color: AppColorTheme().subTitleTextColor,
            ),
          ),
          3.h,
          Card(
            color: Color(0xffF6F6F6),
            child: ListTile(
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
              subtitle: Text("Father"),
              subtitleTextStyle: AppTextTheme().lightText.copyWith(
                color: AppColorTheme().subTitleTextColor,
              ),
              trailing: Row(
                spacing: 5,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text("View Profile", style: AppTextTheme().bodyText),
                  Icon(Icons.arrow_forward_ios, size: 12),
                ],
              ),
            ),
          ),
          10.h,

          ],
          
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
