part of 'views.dart';

class TeamRequestView extends StatefulWidget {
  const TeamRequestView({super.key});

  @override
  State<TeamRequestView> createState() => _TeamRequestViewState();
}

class _TeamRequestViewState extends State<TeamRequestView> {
   final List<String> gameTypes = [
    "All",
    "Sport",
    "Level",
    "Date"
  ];
  int selectIndex = 0;
  @override
  Widget build(BuildContext context) {
    return CustomScreenTemplateWidget(
      
      title: "Fill In Requests", child: Padding(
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
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Row(
                    children: [
                      Expanded(child: Column(
                        spacing: 5,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("UG12 Baseball – vs Wildcats", style: AppTextTheme().bodyText,),
                          Text("Saturday, June 15 – 3:00 PM", style: AppTextTheme().bodyText.copyWith(
                            color: AppColorTheme().black.withValues(alpha: 0.4)
                          ),),
                          Row(
                            children: [
                              Icon(Icons.location_on, size: 18,color: AppColorTheme().black.withValues(alpha: 0.8) ,),
                               Text("Riverside Stadium", style: AppTextTheme().bodyText.copyWith(
                            color: AppColorTheme().black.withValues(alpha: 0.4)
                          ),),
                            ],
                          ),
                           Text("0 Request Received", style: AppTextTheme().bodyText.copyWith(
                            color: AppColorTheme().black.withValues(alpha: 0.4)
                          ),),
                  
                        ],
                      )),
                      CustomElevatedButton(
                        title: "View Game",
                        onTap: (){
                          context.pushPage(TeamManagerGameRequestView());
                        },
                        buttonColor: AppColorTheme().primary,
                        height: 32,
                        padding: EdgeInsets.symmetric(
                          vertical: 0,
                          horizontal: 10
                        ),
                      )
                    ],
                  ),
                ),
              );
            }, separatorBuilder: (context, index)=>10.h, itemCount: 2),
          )

        ],
      ),
    ));

  }
}