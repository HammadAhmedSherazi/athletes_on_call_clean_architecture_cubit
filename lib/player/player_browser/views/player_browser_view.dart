part of 'views.dart';

class PlayerBrowserView extends StatefulWidget {
  const PlayerBrowserView({super.key});

  @override
  State<PlayerBrowserView> createState() => _PlayerBrowserViewState();
}

class _PlayerBrowserViewState extends State<PlayerBrowserView> {
   final List<String> gameTypes = [
    "All",
    "Sport",
    "Level",
    "Date"
  ];
  final List<GameModel> demoGames = [
  GameModel(
    gameType: "Baseball",
    category: "U-18",
    title: "Yankees vs Red Sox",
    place: "Yankee Stadium",
    date: DateTime(2025, 7, 12, 19, 30),
    image: "https://www.si.com/.image/t_share/MTk2ODUyMzIzNzc4MDQ0OTkw/mlb_white_sox_gettyimages-1325614881-1.jpg",
  ),
  GameModel(
    gameType: "Baseball",
    category: "U-14",
    title: "Junior League Finals",
    place: "LA",
    date: DateTime(2025, 7, 14, 15, 00),
    image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS6K11kHjRG1yypYiuQQ56dPVzlUmILiySYuw&s",
  ),
  GameModel(
    gameType: "Softball",
    category: "U-11",
    title: "New York City Tournament",
    place: "Central Park Grounds",
    date: DateTime(2025, 7, 20, 18, 00),
    image: "https://i.pinimg.com/236x/e4/7e/5f/e47e5f73b3a5c8893c03ba594433e948.jpg",
  ),
  GameModel(
    gameType: "Softball",
    category: "U-13",
    title: "College Baseball Showdown",
    place: "University Stadium, Boston",
    date: DateTime(2025, 7, 22, 16, 30),
    image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS5BMK8_9HNZwVwU4Eaz8VHIp1YRYhF23qAR8JusA3niDRp0pFm7MX1l5Fv2CEuk9ee1lI&usqp=CAU",
  ),
  GameModel(
     gameType: "Baseball",
    category: "U-14",
    title: "Regional Qualifiers",
    place: "Chicago",
    date: DateTime(2025, 7, 25, 14, 00),
    image: "https://mrwallpaper.com/images/thumbnail/a-baseball-stadium-at-sunset-xul38e4831ja0d6h.jpg",
  ),
];
  int selectIndex = 0;
  @override
  Widget build(BuildContext context) {
    return  CustomScreenTemplateWidget(
      showBackButton: false,
      title: "Browse Games", child: Padding(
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
              final item = demoGames[index];
              return GameDetailCardWidget(item: item);
            }, separatorBuilder: (context, index)=>Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 16
              ),
              child: Divider(),
            ), itemCount: demoGames.length),
          )

        ],
      ),
    ));
  }
}

class GameDetailCardWidget extends StatelessWidget {
  const GameDetailCardWidget({
    super.key,
    required this.item,
  });

  final GameModel item;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        context.pushPage(GameDetailView());
      },
      child: Row(
      children: [
        Expanded(child: Column(
          spacing: 5,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GameTypeLabelWidget(title: item.gameType,),
            
            SubTitleTextWidget(title: item.title),
            Text(item.category,style: AppTextTheme().lightText.copyWith(
              color: AppColorTheme().lightGrey
            ),),
            Text("${item.place}, ${Helpers.formatTime12Hour(item.date)}",style: AppTextTheme().lightText.copyWith(
              color: AppColorTheme().lightGrey
            ),),
          ],
        )),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: ImageNetworkWidget(imageUrl: item.image,width: 130, height: 70,),
        )
      ],
                  ),
    );
  }
}


class FilterBottomSheet extends StatefulWidget {
  const FilterBottomSheet({super.key});

  @override
  State<FilterBottomSheet> createState() =>
      _FilterBottomSheetState();
}

class _FilterBottomSheetState
    extends State<FilterBottomSheet> {
  late final TextEditingController locationTextEditController;
  num radius = 0.0;
 
  @override
  void initState() {
    locationTextEditController = TextEditingController(
      text: "Forest Hills, Queens, NY 11375",
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return CustomModalWidget(
      title: "Filter",
      buttonText: "Apply Filter",

      onTap: () {
        context.popPage();
      },
      children: [
        Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 20, vertical: 10),
          child: Text(
            "Kindly select your age first in order to continue",
            textAlign: TextAlign.center,
            style: AppTextTheme().bodyText.copyWith(
              fontSize: 18,
              color: AppColorTheme().black.withValues(alpha: 0.6),
            ),
          ),
        ),
        10.h,
         LabelDropDownWidget(
            label: "Sports",
            hintText: "Select a sport",
            options: [
              CustomDropDownOption(
                value: "softball",
                displayOption: "Softball",
              ),
              CustomDropDownOption(
                value: "baseball",
                displayOption: "Baseball",
              ),
            ],
            onChanged: (value) => {},
          ),
          10.h,
          LabelDropDownWidget(
              label: "U-Level",
              hintText: "Select a level",
              options: List.generate(11, (index) {
                final level = index + 8; // starts at 8
                return CustomDropDownOption(
                  value: 'U-$level',
                  displayOption: 'U-$level',
                );
              }),
              onChanged: (value) => {},
            ),
            10.h,
            LabeledTextField(
            label: "Location",
            hintText: "Select Location",
            readOnly: true,
            onTap: () {
              // Helpers.openBottomSheet(
              //   context: context,
              //   child: FilterBottomSheet(),
              // );
            },
            suffixIcon: Icon(Icons.location_on, color: AppColorTheme().grey),
          ),

        
       
      ],
    );
  }
}

