part of 'views.dart';

class ParentMessageRequest extends StatefulWidget {
  const ParentMessageRequest({super.key});

  @override
  State<ParentMessageRequest> createState() => _ParentMessageRequestState();
}

class _ParentMessageRequestState extends State<ParentMessageRequest> {
  final List<MessageRequestDataModel> demoMessageRequests = [
  MessageRequestDataModel(
    name: "Emma Watson",
    image: "https://randomuser.me/api/portraits/women/22.jpg",
    message: "Hi, can I join your team?",
   
  ),
  MessageRequestDataModel(
    name: "Noah Smith",
    image: "https://randomuser.me/api/portraits/men/19.jpg",
    message: "Looking forward to the game!",
   
  ),
];
  @override
  Widget build(BuildContext context) {
    return CustomScreenTemplateWidget(title: "Message Request", child: ListView.separated(
      padding: AppTheme().pagePadding,
      itemBuilder: (context, index) {
        final request = demoMessageRequests[index];
        return Column(
          spacing: 10,
          children: [
            Container(
              decoration: BoxDecoration(
                border: Border.all(
                  color: Color(0xffE1E1E1)
                ),
                borderRadius: BorderRadius.circular(8)
              ),
              child: ListTile(
                leading: UserProfileImageWidget(imageUrl: request.image, radius: 25,),
                title: Text(request.name),
                subtitle: Text(request.message),
                subtitleTextStyle: AppTextTheme().bodyText.copyWith(
                  color: AppColorTheme().black.withValues(alpha: 0.4)
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CustomElevatedButton(
                      padding: EdgeInsets.symmetric(
                        vertical: 0,
                        horizontal: 20
                      ),
                      onTap: (){
                        context.pushPage(ChattingView());
                      },
                      height: 30,
                      title: "View",
                      buttonColor: AppColorTheme().primary,
                    )
                  ],
                ),
              ),
            ),
            Row(
              spacing: 10,
              children: [
                Expanded(child: CustomOutlineButton(
                  height: 44,
                  title: "Reject",
                  padding: EdgeInsets.zero,
                )),
                 Expanded(child: CustomElevatedButton(
                  height: 44,
                  title: "Approve",
                   padding: EdgeInsets.zero,
                ))
              ],
            )
          ],
        ) ;
      }, separatorBuilder: (context, index)=>Padding(padding: EdgeInsets.symmetric(
        vertical: 15
      ), child: Divider(),), itemCount: demoMessageRequests.length));
  }
}