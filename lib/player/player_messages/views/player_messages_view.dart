part of 'views.dart';

class PlayerMessagesView extends StatefulWidget {
  const PlayerMessagesView({super.key});

  @override
  State<PlayerMessagesView> createState() => _PlayerMessagesViewState();
}

class _PlayerMessagesViewState extends State<PlayerMessagesView> {
  @override
  Widget build(BuildContext context) {
    return CustomScreenTemplateWidget(
      showBackButton: false,
      title: "Messages", child: Padding(padding: AppTheme().pagePadding, child: Column(
      children: [
         CustomTextField(
            prefixIcon: Padding(
              padding: const EdgeInsets.all(10.0),
              child: SvgPicture.asset(AppIcons.navSearchIcon,),
            ),
            hintText: "Search",
           
          ),
          15.h,
        Expanded(child:ListView.separated(itemBuilder: (context, index)=>ListTile(
          onTap: (){
            context.pushPage(ChattingView());
          },
          contentPadding: EdgeInsets.symmetric(
            horizontal: 0
          ),
          leading: UserProfileImageWidget(imageUrl: "",radius: 30,),
          title: Text("Coach Alex"),
          subtitle: Text("I'm looking for a player for my team."),
          subtitleTextStyle: AppTextTheme().bodyText.copyWith(
            color: AppColorTheme().subTitleTextColor
          ),
        ), separatorBuilder: (context, index)=> 10.h, itemCount: 5))
      ],
    ),));
  }
}