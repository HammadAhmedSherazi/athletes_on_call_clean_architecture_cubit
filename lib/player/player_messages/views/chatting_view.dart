part of 'views.dart';

class ChattingView extends StatefulWidget {
  final bool isMessageRequest;
  const ChattingView({super.key, this.isMessageRequest = false});

  @override
  State<ChattingView> createState() => _ChattingViewState();
}

class _ChattingViewState extends State<ChattingView> {
  final List<ChatMessageModel> messages = [
    ChatMessageModel(
      userName: "Coach Alex",
      message:
          "Hi Ethan, I've reviewed your training request and it looks great. However, we need parental consent before proceeding. Please have your parent approve the request in the app.",
      time: DateTime.now(),
      isUserMessage: true,
    ),
    ChatMessageModel(
      userName: "Ethan Carter",
      message: "Okay, I'll ask my mom to approve it now.",
      time: DateTime.now(),
      isUserMessage: false,
    ),
    ChatMessageModel(
      userName: "Coach Alex",
      message:
          "Great, once approved, we can schedule your first session. Let me know if you have any questions.",
      time: DateTime.now(),
      isUserMessage: true,
    ),
  ];
  @override
  Widget build(BuildContext context) {
    final role = context.read<AuthenticationCubit>().state.selectedRole;
    return Scaffold(
      appBar: AppBar(
        leadingWidth: 30,
        backgroundColor: Colors.white,

        title: Row(
          spacing: 12,
          children: [
            // Profile Image
            UserProfileImageWidget(imageUrl: "", radius: 25),

            // Active Now + Red Dot
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Coach Alex",
                  style: AppTextTheme().bodyText.copyWith(fontSize: 16),
                ),
                Row(
                  children: [
                    Text(
                      'Active Now',
                      style: AppTextTheme().bodyText.copyWith(
                        color: AppColorTheme().black.withValues(alpha: 0.4),
                      ),
                    ),
                    const SizedBox(width: 6),
                    const CircleAvatar(radius: 5, backgroundColor: Colors.red),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          if(role == AuthRole.playerUnder18)
          Container(
            width: double.infinity,
            margin: EdgeInsets.only(top: 5),
            padding: EdgeInsets.symmetric(
              vertical: 8,
              horizontal: AppTheme.horizontalPadding,
            ),
            decoration: BoxDecoration(
              color: AppColorTheme().red.withValues(alpha: 0.1),
            ),
            child: Row(
              spacing: 10,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SvgPicture.asset(AppIcons.securityIcon),
                Expanded(
                  child: Text.rich(
                    style: AppTextTheme().lightText.copyWith(fontSize: 16),
                    TextSpan(
                      children: [
                        TextSpan(
                          text: "This chat is being monitored by ",
                          style: AppTextTheme().lightText.copyWith(
                            fontSize: 16,
                            color: AppColorTheme().black.withValues(alpha: 0.6),
                          ),
                        ),
                        TextSpan(text: "Sara Johnson"),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.separated(
              
              
              padding: EdgeInsets.symmetric(
                horizontal: AppTheme.horizontalPadding,
                vertical: AppTheme.horizontalPadding,
              ),
              itemBuilder: (context, index) {
                final message = messages[index];
                return Column(
                  crossAxisAlignment:
                      message.isUserMessage
                          ? CrossAxisAlignment.start
                          : CrossAxisAlignment.end,
                  spacing: 5,
                  children: [
                    Text(
                      message.userName,
                      style: AppTextTheme().lightText.copyWith(
                        color: AppColorTheme().darkGrey,
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: 16,
                      ),
                      margin:
                          !message.isUserMessage
                              ? EdgeInsets.only(left: context.mWidth * 0.25)
                              : null,
                      decoration: BoxDecoration(
                        color:
                            message.isUserMessage
                                ? Color(0xffF0F2F5)
                                : AppColorTheme().secondary,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        message.message,
                        style: AppTextTheme().lightText.copyWith(
                          fontSize: 16,
                          color:
                              !message.isUserMessage
                                  ? AppColorTheme().white
                                  : AppColorTheme().black,
                        ),
                      ),
                    ),
                  ],
                );
              },
              separatorBuilder: (context, index) => 30.h,
              itemCount: messages.length,
            ),
          ),
          Container(
            height: context.mHeight * 0.17,
            padding: EdgeInsets.symmetric(
              horizontal: AppTheme.horizontalPadding,
              vertical: 10
            ),
            decoration: BoxDecoration(
              color: Color(0xffF7F7F7)
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  spacing: 5,
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 50,
                        child: TextField(
                          style: AppTextTheme().bodyText,
                          decoration: InputDecoration(
                            hintText: "Send Message",
                            isDense: true,
                            hintStyle: AppTextTheme().bodyText.copyWith(
                              color: AppColorTheme().black.withValues(alpha: 0.4)
                            ),
                            prefixIcon: IconButton(onPressed: (){}, icon: Icon(Icons.camera_alt_outlined, color: AppColorTheme().black.withValues(alpha: 0.4), size: 25,)),
                            filled: true,
                            fillColor: Colors.white,
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Colors.transparent
                              ),
                              
                              borderRadius: BorderRadius.horizontal(
                                left: Radius.circular(28),
                                right: Radius.circular(28),
                                
                              )
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Colors.transparent
                              ),
                              
                              borderRadius: BorderRadius.horizontal(
                                left: Radius.circular(28),
                                right: Radius.circular(28),
                                
                              )
                            )
                          ),
                        ),
                      ),
                    ),
                    Container(
                      height: 50,
                      width: 50,
                       padding: const EdgeInsets.all(14.0),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColorTheme().secondary
                      ),
                      child: SvgPicture.asset(AppIcons.sendIcon),
                    )
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomElevatedButton(
                      height: 40,
                      width: 140,
                      fontColor: AppColorTheme().black,
                      title: "Block",
                      padding: EdgeInsets.zero,
                      buttonColor: Color(0xffE1E1E1) ,
                    ),
                    20.w,
                    CustomElevatedButton(
                      height: 40,
                      width: 140,
                      fontColor: AppColorTheme().black,
                      title: "Report",
                      padding: EdgeInsets.zero,
                      buttonColor: Color(0xffE1E1E1) ,
                    )
                  ],
                ),
                5.h,
              ],
            ),
          )
        ],
      ),
    );
  }
}
