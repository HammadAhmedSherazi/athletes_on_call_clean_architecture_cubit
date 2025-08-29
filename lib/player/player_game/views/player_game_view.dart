part of 'views.dart';

class PlayerGameView extends StatelessWidget {
  const PlayerGameView({super.key});

  @override
  Widget build(BuildContext context) {
   final List<BookedGameModel> bookedGames = [
  BookedGameModel(
    title: "Yankees vs Red Sox",
    gameType: "Baseball",
    type: "Tournment",
    category: "U-15",
    date: DateTime(2025, 7, 12, 19, 30),
    image: "https://www.si.com/.image/t_share/MTk2ODUyMzIzNzc4MDQ0OTkw/mlb_white_sox_gettyimages-1325614881-1.jpg",
  ),
  BookedGameModel(
    title: "Junior League Finals",
    gameType: "Softball",
    type: "Tournment",
    category: "U-18",
    date: DateTime(2025, 7, 14, 15, 00),
    image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS6K11kHjRG1yypYiuQQ56dPVzlUmILiySYuw&s",
  ),
  BookedGameModel(
    title: "New York City Tournament",
    gameType: "Baseball",
    type: "Trail",
    category: "U-14",
    date: DateTime(2025, 7, 20, 18, 00),
    image: "https://i.pinimg.com/236x/e4/7e/5f/e47e5f73b3a5c8893c03ba594433e948.jpg",
  ),
  BookedGameModel(
    title: "College Baseball Showdown",
    gameType: "Baseball",
    type: "Tournment",
    category: "U-18",
    date: DateTime(2025, 7, 22, 16, 30),
    image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS5BMK8_9HNZwVwU4Eaz8VHIp1YRYhF23qAR8JusA3niDRp0pFm7MX1l5Fv2CEuk9ee1lI&usqp=CAU",
  ),
  BookedGameModel(
    title: "Regional Qualifiers",
    gameType: "Softball",
     type: "Trail",
    category: "U-15",
    date: DateTime(2025, 7, 25, 14, 00),
    image: "https://mrwallpaper.com/images/thumbnail/a-baseball-stadium-at-sunset-xul38e4831ja0d6h.jpg",
  ),
];

 
    return CustomScreenTemplateWidget(
      showBackButton: false,
      title: "Booked Games", child: ListView.separated(
        padding: AppTheme().pagePadding,
        itemBuilder: (context, index)=>BookedGameDetailCardWidget(item: bookedGames[index]), separatorBuilder: (context, index)=> Padding(
          padding: const EdgeInsets.symmetric(
            vertical: 16
          ),
          child: const Divider(),
        ), itemCount: bookedGames.length));
  }
}
class BookedGameDetailCardWidget extends StatelessWidget {
  const BookedGameDetailCardWidget({
    super.key,
    required this.item,
  });

  final BookedGameModel item;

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
            GameTypeLabelWidget(title: item.gameType),

            SubTitleTextWidget(title: item.title),
            Text('${item.category} · ${item.type}',style: AppTextTheme().lightText.copyWith(
              color: AppColorTheme().lightGrey
            ),),
            Text("${Helpers.formatDate2(item.date)} · ${Helpers.formatTime12Hour(item.date)}",style: AppTextTheme().lightText.copyWith(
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

class GameTypeLabelWidget extends StatelessWidget {
  const GameTypeLabelWidget({
    super.key,
    required this.title,
  });

  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 2
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.horizontal(
          left: Radius.circular(15),
          right: Radius.circular(15)
        ),
        color: AppColorTheme().primary
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 5,
        children: [
          SvgPicture.asset(setIcon(title)),
          Text(title, style: AppTextTheme().bodyText.copyWith(
            color: AppColorTheme().white
          ),),
        ],
      ),
    );
  }
}
setIcon(String type){
  switch (type) {
    case "Baseball":
    return AppIcons.baseballTypeIcon;
    case "Softball":
    return AppIcons.softballTypeIcon; 
    
  }
}