part of 'views.dart';

class ApplyRequestView extends StatefulWidget {

  const ApplyRequestView({super.key});

  @override
  State<ApplyRequestView> createState() => _ApplyRequestViewState();
}

class _ApplyRequestViewState extends State<ApplyRequestView> {
  bool isChecked1 = false;
  bool isChecked2 = false;
  int selectChildIndex = -1;
  final List<ChildrenProfileModelData> demoChildrenProfileModelDatas = [
  ChildrenProfileModelData(
    name: "Ethan Jenkins",
    category: "UG14",
    gameType: "Baseball",
    image: "https://randomuser.me/api/portraits/men/10.jpg",
  ),
  ChildrenProfileModelData(
    name: "Sophia Lee",
    category: "UG12",
    gameType: "Softball",
    image: "https://randomuser.me/api/portraits/women/21.jpg",
  ),
  ChildrenProfileModelData(
    name: "Liam Khan",
    category: "UG16",
    gameType: "Baseball",
    image: "https://randomuser.me/api/portraits/men/15.jpg",
  ),
];

  
  @override
  Widget build(BuildContext context) {
    final role = context.read<AuthenticationCubit>().state.selectedRole;
    final currentDate = DateTime.now();
    return CustomScreenTemplateWidget(
      title: "Apply Request",
      showBottomButton: true,
      bottomWidget: role == AuthRole.playerUnder18 ? Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 13,
        children: [
          CustomElevatedButton(
            title: "Confirm",
            onTap: (){
              context.popPage();
              context.pushReplacementPage(RequestStatusView());
            },
          ),
          Text("Parent Approval Need*", style: AppTextTheme().bodyText.copyWith(
            fontSize: 16,
            color: AppColorTheme().subTitleTextColor
          ),)
        ],
      ) : CustomElevatedButton(
            title: "Confirm",
            onTap: (){
              context.popPage();
              context.pushReplacementPage(RequestStatusView());
            },
          ),
      child: ListView(
        padding: AppTheme().pagePadding.copyWith(
          bottom: 140
        ),
        children: [
          if(role == AuthRole.player18OrOver || role == AuthRole.playerUnder18)...[
            SmallTitleTextWidget(title: "Position"),
          16.h,
          LabelDropDownWidget(
            label: "Select Position",
            hintText: "Select a position",
            onChanged: (value) {},
            options: [
              CustomDropDownOption(value: 'Pitcher', displayOption: 'Pitcher'),
              CustomDropDownOption(value: 'Catcher', displayOption: 'Catcher'),
              CustomDropDownOption(
                value: 'First Baseman',
                displayOption: 'First Baseman',
              ),
              CustomDropDownOption(
                value: 'Second Baseman',
                displayOption: 'Second Baseman',
              ),
              CustomDropDownOption(
                value: 'Third Baseman',
                displayOption: 'Third Baseman',
              ),
              CustomDropDownOption(
                value: 'Shortstop',
                displayOption: 'Shortstop',
              ),
              CustomDropDownOption(
                value: 'Left Fielder',
                displayOption: 'Left Fielder',
              ),
              CustomDropDownOption(
                value: 'Center Fielder',
                displayOption: 'Center Fielder',
              ),
              CustomDropDownOption(
                value: 'Right Fielder',
                displayOption: 'Right Fielder',
              ),
            ],
          ),
          ],
          
          if(role == AuthRole.parent) ...[
            Text(
            "Select Child",
            style: AppTextTheme().bodyText.copyWith(
              color: AppColorTheme().black.withValues(alpha: 0.6),
            ),
          ),
          10.h,
          ListView.separated(itemBuilder: (context, index) {
            final profile = demoChildrenProfileModelDatas[index];
            
            return Container(
              decoration: BoxDecoration(
                color:  Color(0xffF6F6F6),
                borderRadius: BorderRadius.circular(8),
                border:  Border.all(
                  color: index == selectChildIndex ? AppColorTheme().primary : Color(0xff0a264933).withValues(alpha: 0.2),
                  width: 1
                ) 
              ),
              child: ListTile(
                onTap: (){
                  selectChildIndex = index;
                  setState(() {
                    
                  });
                },
              contentPadding: EdgeInsets.symmetric(horizontal: 10),
              leading: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    width: 1,
                    color: AppColorTheme().secondary
                  )
                ),
                child: UserProfileImageWidget(
                  imageUrl: profile.image,
                  radius: 24,
                ),
              ),
              title: Text(profile.name),
              titleTextStyle: AppTextTheme().bodyText.copyWith(
                color: AppColorTheme().black,
                fontSize: 16,
              ),
              subtitle: Text(profile.category),
              subtitleTextStyle: AppTextTheme().lightText.copyWith(
                color: AppColorTheme().subTitleTextColor,
              ),
              trailing: Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border:  Border.all(
                    width: 1,
                    color: index == selectChildIndex ? AppColorTheme().primary : AppColorTheme().black.withValues(alpha: 0.4)
                  ) 
                ),
                child: index == selectChildIndex ? Container(
                  margin: EdgeInsets.all(2),
                  width: double.infinity,
                  height: double.infinity,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColorTheme().primary
                  ),
                ) : null,
              ),
            ),
            );
          }, separatorBuilder: (context, index)=> 5.h, itemCount: demoChildrenProfileModelDatas.length, shrinkWrap: true, physics: NeverScrollableScrollPhysics(),)
          ],
          
          if(role != AuthRole.parent) ...[
            Text(
            "My Account",
            style: AppTextTheme().bodyText.copyWith(
              color: AppColorTheme().black.withValues(alpha: 0.6),
            ),
          ),
          10.h,
          ProfileDisplayCard(
            name: "John Doe",
            image: AppImages.userImage,
            subTitle: "Green Garden",
           
          ),
          16.h,
          ],
          
          
          DetailInfoWidget(title: "Baseball Game", description: "U14 Boys"),
          16.h,
          DetailInfoWidget(
            title: "Game Date & Time",
            description:
                "${Helpers.formatFullDate(currentDate)} · ${Helpers.formatTime12Hour(currentDate)}",
          ),
          16.h,
          SmallTitleTextWidget(title: "Location"),
          10.h,
          ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(12),
            child: SizedBox(
              height: 201,
              width: double.infinity,
              child: CustomGoogleMapWidget(),
            ),
          ),
          10.h,
          DetailInfoWidget(
            title: "Baseball Field 15",
            description: "Near Meadow Lake",
          ),
          16.h,
          Row(
            spacing: 9,
            children: [
              Checkbox(
                visualDensity: VisualDensity(
                  horizontal: -4.0
                  ,vertical: -4.0
                ),
                splashRadius: 0.0,
                value: isChecked1,
                onChanged: (value) {
                  setState(() {
                    isChecked1 = value!;
                  });
                },
              
                activeColor: AppColorTheme().primary, // checkmark fill
                checkColor: AppColorTheme().white, // checkmark color
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(3)),
              ),
              Text("I Will Be Available for the game", style: AppTextTheme().bodyText.copyWith(
                fontSize: 16
              ),)
            ],
          ),
          Row(
            spacing: 9,
            children: [
              Checkbox(
                visualDensity: VisualDensity(
                  horizontal: -4.0,
                  vertical: -4.0
                ),
                splashRadius: 0.0,
                value: isChecked2,
                onChanged: (value) {
                  setState(() {
                    isChecked2 = value!;
                  });
                },
              
                activeColor: AppColorTheme().primary, // checkmark fill
                checkColor: AppColorTheme().white, // checkmark color
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(3)),
              ),
              Text.rich(
                TextSpan(
                  style:AppTextTheme().bodyText.copyWith(
                fontSize: 16
              ) ,
                  children: [
                  TextSpan(text: "I agree with "),
                  TextSpan(text: "Terms & Conditions", style: AppTextTheme().bodyText.copyWith(
                fontSize: 16,
                decoration: TextDecoration.underline
              ),),
                ])
              ),
              
            ],
          ),
        ],
      ),
    );
  }
}

class ProfileDisplayCard extends StatelessWidget {
  final String name;
  final String image;
  final String subTitle;
  final VoidCallback? onTap;
  const ProfileDisplayCard({
    super.key,
    required this.name,
    required this.image,
    required this.subTitle,
    this.onTap
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Color(0xffF6F6F6),
      child: ListTile(
        onTap: onTap,
        contentPadding: EdgeInsets.symmetric(horizontal: 10),
        leading: UserProfileImageWidget(
          imageUrl: image,
          radius: 24,
        ),
        title: Text(name),
        titleTextStyle: AppTextTheme().bodyText.copyWith(
          color: AppColorTheme().black,
          fontSize: 16,
        ),
        subtitle: Text(subTitle),
        subtitleTextStyle: AppTextTheme().lightText.copyWith(
          color: AppColorTheme().subTitleTextColor,
        ),
      ),
    );
  }
}
