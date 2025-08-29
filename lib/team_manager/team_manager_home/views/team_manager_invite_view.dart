part of 'views.dart';

class TeamManagerInviteView extends StatefulWidget {
  const TeamManagerInviteView({super.key});

  @override
  State<TeamManagerInviteView> createState() => _TeamManagerInviteViewState();
}

class _TeamManagerInviteViewState extends State<TeamManagerInviteView> {
   final List<String> gameTypes = [
    "All",
    "Near me",
    "Already Played",
    "Boy"
  ];
  
  int selectIndex = 0;
  @override
  Widget build(BuildContext context) {
    return CustomScreenTemplateWidget(title: "Invite Player", child: Padding(
      padding: AppTheme().pagePadding,
      child: Column(
        children: [
          CustomTextField(
            prefixIcon: Padding(
              padding: const EdgeInsets.all(10.0),
              child: SvgPicture.asset(AppIcons.navSearchIcon,),
            ),
            hintText: "Search",
            suffixIcon: IconButton(onPressed: (){
              Helpers.openBottomSheet(context: context, child: FilterBottomSheet());
            }, icon: SvgPicture.asset(AppIcons.filterIcon,)),
          ),
          15.h,
          CustomSelectChipWidget(options: gameTypes, selectedIndex: selectIndex, onSelected: (index){
            setState(() {
              selectIndex = index;
            });
          }),

         
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.symmetric(
                vertical: 20
              ),
              itemBuilder: (context, index) {
              
              return Card(
                child: ListTile(
                  leading: UserProfileImageWidget(imageUrl: ""),
                  title: Text("John Adams"),
                  subtitle: Text("Midfielder · U12"),
                  subtitleTextStyle: AppTextTheme().bodyText.copyWith(
                    color: AppColorTheme().black.withValues(alpha: 0.3)
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CustomElevatedButton(
                        height: 30,
                        padding: EdgeInsets.symmetric(
                          horizontal: 15
                        ),
                        buttonColor: AppColorTheme().primary,
                        title: "Invite",
                      )
                    ],
                  ),
                ),
              );
            }, separatorBuilder: (context, index)=>5.h, itemCount: 5),
          )

        ],
      ),
    ));
  
  }
}