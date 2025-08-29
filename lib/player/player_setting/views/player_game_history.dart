part of 'views.dart';

class PlayerGameHistory extends StatefulWidget {
  const PlayerGameHistory({super.key});

  @override
  State<PlayerGameHistory> createState() => _PlayerGameHistoryState();
}

class _PlayerGameHistoryState extends State<PlayerGameHistory> {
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
  @override
  Widget build(BuildContext context) {
    
    return CustomScreenTemplateWidget(title: "Game History", child: ListView.separated(
      padding: AppTheme().pagePadding,
      itemBuilder: (context, index) {
      final item = bookedGames[index];
          final currentLabel = Helpers.getDateLabel(item.date);

          // Check if we should show the date label
          bool showHeader = true;
          if (index > 0) {
            final previous = bookedGames[index - 1];
            showHeader = !Helpers.isSameDay(previous.date, item.date);
          }
      return showHeader
              ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 16, bottom: 6),
                    child: SubTitleTextWidget(title: currentLabel),
                  ),
                  BookedGameDetailCardWidget(item: bookedGames[index]),
                ],
              )
              : BookedGameDetailCardWidget(item: bookedGames[index]);
    }, separatorBuilder: (context, index)=> Padding(padding: EdgeInsets.symmetric(
      vertical: 15
    ), child: Divider(),), itemCount: bookedGames.length));
  }
}