part of 'views.dart';

class PlayerRootView extends StatefulWidget {
  const PlayerRootView({super.key});

  @override
  State<PlayerRootView> createState() => _PlayerRootViewState();
}

class _PlayerRootViewState extends State<PlayerRootView> {
  int selectIndex = 0;
  late final List<BottomItemDataModel> bottomItems;  
  @override
  void didChangeDependencies() {
    final role = context.read<AuthenticationCubit>().state.selectedRole;
    bottomItems = role == AuthRole.playerUnder18 ?  [
    BottomItemDataModel(
      
      label: "Home",
      icon: AppIcons.navHomeIcon,
     
      child: PlayerHomeView(),
    ),
    BottomItemDataModel(
      label: "Calendar",
      icon: AppIcons.navCalendarIcon,
      
      child: PlayerScheduleView(),
    ),
    BottomItemDataModel(
      label: "Browser",
      icon: AppIcons.navSearchIcon,
      
      child: PlayerBrowserView(),
    ),
    BottomItemDataModel(
      label: "Messages",
      icon: AppIcons.navChatIcon,
      
      child: PlayerMessagesView(),
    ),
    ] :  [
    BottomItemDataModel(
      
      label: "Home",
      icon: AppIcons.navHomeIcon,
     
      child: PlayerHomeView(),
    ),
      BottomItemDataModel(
      label: "Browser",
      icon: AppIcons.navSearchIcon,
      
      child: PlayerBrowserView(),
    ),
      BottomItemDataModel(
      label: "Games",
      icon: AppIcons.navGameIcon,
      
      child: PlayerGameView(),
    ),
    BottomItemDataModel(
      label: "Calendar",
      icon: AppIcons.navCalendarIcon,
      
      child: PlayerScheduleView(),
    ),
  
    BottomItemDataModel(
      label: "Messages",
      icon: AppIcons.navChatIcon,
      
      child: PlayerMessagesView(),
    ),
    ];
 
 
    super.didChangeDependencies();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavBarWidget(
        currentIndex: selectIndex,
        items: List.generate(bottomItems.length, (index) {
          final item = bottomItems[index];
          return BottomNavigationBarItem(
            icon: Padding(
              padding: EdgeInsets.only(top: 10.0),
              child: SvgPicture.asset(
               item.icon,
                fit: BoxFit.scaleDown,
                height: 27,
                width: 27,
                colorFilter: selectIndex == index ?ColorFilter.mode(AppColorTheme().secondary, BlendMode.srcIn) : null,
              ),
            ),
            label: item.label,
          );
        }),
        onTap:
            (index) => {
              setState(() {
                selectIndex = index;
              }),
            },
      ),
      body: bottomItems[selectIndex].child,
    );
  }
}