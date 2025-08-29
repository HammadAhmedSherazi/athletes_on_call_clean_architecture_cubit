part of './views.dart';

class PendingApprovalsView extends StatefulWidget {
  const PendingApprovalsView({super.key});

  @override
  State<PendingApprovalsView> createState() => _PendingApprovalsViewState();
}

class _PendingApprovalsViewState extends State<PendingApprovalsView> {
  final List<CoachRequestApprovalsDataModel> demoCoachRequests = [
  
  CoachRequestApprovalsDataModel(
    name: 'Noah Brown',
    startTime: '9:00 AM',
    endTime: '10:00 AM',
    status: 'Approved',
    date: DateTime.now(),
    imageUrl: 'https://randomuser.me/api/portraits/men/41.jpg',
  ),
  CoachRequestApprovalsDataModel(
    name: 'Olivia Taylor',
    startTime: '11:00 AM',
    endTime: '12:00 PM',
    status: 'Awaiting Approval',
    date: DateTime.now(),
    imageUrl: 'https://randomuser.me/api/portraits/women/47.jpg',
  ),
  CoachRequestApprovalsDataModel(
    name: 'William Harris',
    startTime: '2:00 PM',
    endTime: '3:00 PM',
    status: 'Declined',
    date: DateTime.now().subtract(Duration(days: 1)),
    imageUrl: 'https://randomuser.me/api/portraits/men/52.jpg',
  ),
  CoachRequestApprovalsDataModel(
    name: 'Sophia Wilson',
    startTime: '4:00 PM',
    endTime: '5:00 PM',
    status: 'Approved',
    date: DateTime.now().subtract(Duration(days: 1)),
    imageUrl: 'https://randomuser.me/api/portraits/women/65.jpg',
  ),
];

  @override
  Widget build(BuildContext context) {
    return CustomScreenTemplateWidget(
      title: "Status",
      child: ListView(
        padding: AppTheme().pagePadding,
        children: [
          TitleHeadingWidget(title: "Pending Approvals"),
        
        
          ListView.separated(
            padding: EdgeInsets.symmetric(
              vertical: 10
            ),
            physics: NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemBuilder: (context,index) {
              
            final item = demoCoachRequests[index];
    final currentLabel = Helpers.getDateLabel(item.date);

    // Check if we should show the date label
    bool showHeader = true;
    if (index > 0) {
      final previous = demoCoachRequests[index - 1];
      showHeader = !Helpers.isSameDay(previous.date, item.date);
    }

    return showHeader? Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
       
          Padding(
            padding: const EdgeInsets.only(top: 16, bottom: 6),
            child: SubTitleTextWidget(title: currentLabel),
          ),
          RequestTitleWidget(data: item),
        
       
      ],
    ) : RequestTitleWidget(data: item) ;
            }, separatorBuilder: (context,index)=>const Divider(), itemCount: demoCoachRequests.length)

        ],
      ),
    );
  }
}

class RequestTitleWidget extends StatelessWidget {
  final CoachRequestApprovalsDataModel data;
  const RequestTitleWidget({
    super.key,
    required this.data
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
    contentPadding: EdgeInsets.symmetric(
      horizontal: 0,
      vertical: 10
    ),
    leading: UserProfileImageWidget(imageUrl: data.imageUrl, radius: 30,),
    title: Text("Session with ${data.name}" , maxLines: 1,),
    titleTextStyle: AppTextTheme().bodyText.copyWith(
      fontSize: 16,
      color: AppColorTheme().titleTextColor
    ),
    
    
    subtitle: Column(
      spacing: 1,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        2.h,
        Text("${data.startTime} - ${data.endTime}" , maxLines: 1, style: AppTextTheme().lightText.copyWith(
          color: AppColorTheme().subTitleTextColor
        )),
        Text(data.status, maxLines: 1, style: AppTextTheme().lightText.copyWith(
          color: Helpers.setTextColor(data.status)
        )),
    
      ],
    ),
              );
  }
}
