part of './views.dart';

class GameDetailView extends StatelessWidget {
  const GameDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final currentDate = DateTime.now();
    return CustomScreenTemplateWidget(
      showBottomButton: true,
      buttonText: "Apply Now",
      onTap: (){
        context.pushPage(ApplyRequestView());
      },
      title: "Game Detail",
      child: ListView(
        padding: AppTheme().pagePadding.copyWith(
          bottom: 100
        ),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: ImageNetworkWidget(
              imageUrl:
                  'https://lirp.cdn-website.com/c70d7c4a/dms3rep/multi/opt/New_Yankee_Stadium_panorama-1920w.jpg?dm-skip-opt=true',
              height: 201,
            ),
          ),
          10.h,
          SmallTitleTextWidget(title: "Player Needed"),
          7.h,
          Text(
            "Baseball · League Game",
            style: AppTextTheme().bodyText.copyWith(
              color: AppColorTheme().subTitleTextColor,
            ),
          ),
          7.h,
          Text(
            "${Helpers.formatDate2(currentDate)} · ${Helpers.formatTime12Hour(currentDate)} · Baseball Field 15",
            style: AppTextTheme().bodyText.copyWith(
              color: AppColorTheme().subTitleTextColor,
            ),
          ),
          10.h,
          DetailCardWidget(
            title: 'Thunder Hawks',
            subtitle:'Team' ,
            imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRwRu8IUa9g9B1bsTeGRHLNpCjsjRkpnmBURw&s',
            onTap: (){},
          ),
          16.h,
          SmallTitleTextWidget(title: "Game Officals"),
          16.h,
          DetailCardWidget(
            title: 'Team Manager',
            subtitle:'Albert' ,
            imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTdlXsvIvD0OE0jqlmXXIKvvSQe0fYvlXt_Vw&s',
            onTap: (){},
          ),
          10.h,
          DetailCardWidget(
            title: 'Coach',
            subtitle:'John Peter' ,
            imageUrl: 'https://www.cjonline.com/gcdn/presto/2022/06/15/NTCJ/9da8184b-9e75-40e1-af1c-972d4a9f3d7d-IMG_0387.jpg?width=1200&disable=upscale&format=pjpg&auto=webp',
            onTap: (){},
          ),
          10.h,
          DetailCardWidget(
            title: 'Umpire',
            subtitle:'Peter' ,
            imageUrl: 'https://universityschoolnews.com/wp-content/uploads/2022/06/usa_today_10228162.1503178632.jpg',
            onTap: (){},
          ),
           16.h,
          SmallTitleTextWidget(title: "Location"),
          16.h,
          ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(12),
            child: SizedBox(
          height: 201,
          width: double.infinity,
          child: CustomGoogleMapWidget(),
        ),
        
          ),
          15.h,
          DetailInfoWidget(title: "Baseball Game", description: "U14 Boys"),
          10.h,
          DetailInfoWidget(title: "Game Date & Time", description: "${Helpers.formatFullDate(currentDate)} · ${Helpers.formatTime12Hour(currentDate)}"),
          16.h,
          SmallTitleTextWidget(title: "Players Requirements"),
          16.h,
          DetailInfoWidget(title: "U Level", description: "UG14"),
          10.h,
          DetailInfoWidget(title: "Gender", description: "Male"),
          10.h,
          DetailInfoWidget(title: "Positions", description: "Pitcher · Catcher · 1st Base · Utility"),
          10.h,
          DetailInfoWidget(title: "Players Needed", description: "6"),
          10.h,
          DetailInfoWidget(title: "Note", description: "kindly be on time"), 
          16.h,
          SmallTitleTextWidget(title: "Teams"),
          16.h,
          DetailInfoWidget(title: "Team A: Downtown", description: "Coach: Alex Johnson"),
          10.h,
          DetailInfoWidget(title: "Team B: Eagles", description: "Coach: Sarah Lee"),
          16.h,
          SmallTitleTextWidget(title: "Compensation / Fess"),
          16.h,
          DetailInfoWidget(title: "Compensation", description: "\$50"),


          
        ],
      ),
    );
  }
}

class DetailCardWidget extends StatelessWidget {
  final String title;
  final String subtitle;
  final String imageUrl;
  final String? buttonText;
  final VoidCallback onTap;
  const DetailCardWidget({
    super.key,
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    required this.onTap,
    this.buttonText
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColorTheme().white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColorTheme().black.withValues(alpha: 0.10), width: 0.5),
        boxShadow: [
          BoxShadow(
            color: AppColorTheme().black.withValues(alpha: 0.25),
            blurRadius: 5.70,
            offset: Offset(0, 2),
            spreadRadius: 0,
          ),
        ],
      ),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 0
        ),
        visualDensity: VisualDensity(
          vertical: -4.0
        ),
        leading: UserProfileImageWidget(imageUrl: imageUrl),
        title: Text(title, maxLines: 1,),
        subtitle: Text(subtitle, maxLines: 1,),
        subtitleTextStyle: AppTextTheme().lightText.copyWith(
          color: AppColorTheme().black.withValues(alpha: 0.4)
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomElevatedButton(
              radius: 4,
              onTap: onTap,
              padding: EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 8
              ),
              fontColor: AppColorTheme().white,
              title: buttonText ?? "View Details",
              buttonColor: AppColorTheme().primary,
            )
          ],
        ),
      ),
    );
  }
}


