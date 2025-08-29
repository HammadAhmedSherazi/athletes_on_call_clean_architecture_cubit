part of 'views.dart';

class CoachRequestView extends StatefulWidget {
  const CoachRequestView({super.key});

  @override
  State<CoachRequestView> createState() => _CoachRequestViewState();
}

class _CoachRequestViewState extends State<CoachRequestView> {
  final List<CoachRequestDataModel> demoCoachRequests = [
  CoachRequestDataModel(
    title: 'Coach Rachel requested a training session.',
    image: 'https://example.com/session.jpg',
    gameType: 'Baseball',
    playerCategory: '14U',
    location: '123 Main Street, NY',
    date: DateTime(2025, 6, 25, 17, 0),
    coachName: 'Rachel',
    coachImage: 'https://example.com/coach_rachel.jpg',
    isConfirmed: false,
  ),
  CoachRequestDataModel(
    title: 'Fill-In Game Confirmed for Ethan – vs Wildcats',
    image: 'https://example.com/game.jpg',
    gameType: 'Baseball',
    playerCategory: '14U',
    location: '123 Main Street, NY',
    date: DateTime(2025, 6, 28, 15, 0),
    coachName: 'Rachel',
    coachImage: 'https://example.com/coach_rachel.jpg',
    isConfirmed: true,
  ),
  CoachRequestDataModel(
    title: 'Coach Mia scheduled a pitching clinic.',
    image: 'https://example.com/clinic.jpg',
    gameType: 'Softball',
    playerCategory: '16U',
    location: '456 Elm Avenue, LA',
    date: DateTime(2025, 6, 30, 10, 30),
    coachName: 'Mia',
    coachImage: 'https://example.com/coach_mia.jpg',
    isConfirmed: true,
  ),
];


  @override
  Widget build(BuildContext context) {
    return CustomScreenTemplateWidget(title: "Request & Approvals", child: ListView.separated(
      padding: AppTheme().pagePadding,
      itemBuilder: (context, index) {
        final request = demoCoachRequests[index];
        return Column(
        spacing: 17,
      children: [
        Container(
          padding: EdgeInsets.all(10),
         decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: Color(0xffF8F8F8),
            border: Border.all(
              color: Color(0xffE9E9E9)
            )
         ),
          child: !request.isConfirmed?  Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: Column(
                spacing: 3,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(request.title, style: AppTextTheme().bodyText,),
                  Row(
                    spacing: 5,
                    children: [
                      UserProfileImageWidget(imageUrl: request.coachImage, radius: 15,),
                      Text(request.coachName),
                     
                    ],
                  ),
                   Text("${request.gameType} · ${request.playerCategory} · Tournament", style: AppTextTheme().bodyText.copyWith(
                    color: Color(0xff6B7582)
                   ),),
                   Text(request.location, style: AppTextTheme().bodyText.copyWith(
                    color: Color(0xff6B7582)
                   ),),
                   Text("10/20/24 · 10:00 AM ", style: AppTextTheme().bodyText.copyWith(
                    color: Color(0xff6B7582)
                   ),)  
                  
                ],
              )),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: ImageNetworkWidget(imageUrl: "", width: 108, height: 70,),
              )
            ],
          ) : Stack(
            children: [
              Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: Column(
                spacing: 3,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(request.title, style: AppTextTheme().bodyText,),
                  Row(
                    spacing: 5,
                    children: [
                      UserProfileImageWidget(imageUrl: request.coachImage, radius: 15,),
                      Text(request.coachName),
                     
                    ],
                  ),
                   Text("${request.gameType} · ${request.playerCategory} · Tournament", style: AppTextTheme().bodyText.copyWith(
                    color: Color(0xff6B7582)
                   ),),
                   Text(request.location, style: AppTextTheme().bodyText.copyWith(
                    color: Color(0xff6B7582)
                   ),),
                   Text("10/20/24 · 10:00 AM ", style: AppTextTheme().bodyText.copyWith(
                    color: Color(0xff6B7582)
                   ),)  
                  
                ],
              )),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: ImageNetworkWidget(imageUrl: "", width: 108, height: 70,),
              )
            ],
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child: Icon(Icons.verified))
            ],
          ),
        ),
      !request.isConfirmed? Row(
          spacing: 15,
          children: [
            Expanded(
              child: CustomOutlineButton(
                borderColor: AppColorTheme().secondary,
                padding: EdgeInsets.zero,
                height: 44,
                title: 'Reject',
                fontColor: AppColorTheme().secondary,
              ),
            ),
            Expanded(
              child: CustomElevatedButton(
                buttonColor: AppColorTheme().primary,
                title: "Approve",
               height: 44,
               padding: EdgeInsets.zero,
                
              ),
            )
          ],
        ) : CustomElevatedButton(
          height: 44,
          buttonColor: AppColorTheme().primary,
          title: "Send Message",
        )
      ],
          );
      }, separatorBuilder: (context, index)=> Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 15
      ),
      child: const Divider(),
    ), itemCount: demoCoachRequests.length));
  }
}