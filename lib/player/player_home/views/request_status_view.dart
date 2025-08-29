part of 'views.dart';

class RequestStatusView extends StatelessWidget {
  const RequestStatusView({super.key});

  @override
  Widget build(BuildContext context) {
    final currentDate = DateTime.now();
    final role = context.read<AuthenticationCubit>().state.selectedRole;
    return CustomScreenTemplateWidget(
      showBottomButton: true,
      bottomWidget: CustomElevatedButton(
        onTap: (){
          context.popPage();
        },
        buttonColor: AppColorTheme().primary,
        radius: 8 ,
        height: 42,
        title: "Cancel Request",
        padding: EdgeInsets.symmetric(
          vertical: 0
        ),
        fontColor: AppColorTheme().white,
      ),
      title: "Request Sent", child: 
    ListView(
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
          SmallTitleTextWidget(title: "${ApiConfig.userType} Needed"),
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
          if(role == AuthRole.parent)...[
             SmallTitleTextWidget(title: "Child Selected"),
            10.h,
            ProfileDisplayCard(name: "Emily Jenkins", image: "https://randomuser.me/api/portraits/men/10.jpg", subTitle: "Green Garden"),
            16.h,
          ],
          SmallTitleTextWidget(title: "Status"),
          10.h,
          // StepperExample()
          CustomStepperExample(
            steps: [
  StepDataModel(title: 'Parent Approved', subtitle: 'Sarah Jenkins has approved your request. Waiting for Coach to confirm.', isActive: true),
  StepDataModel(title: 'Coach Approved', subtitle: 'You’ve been selected by Coach Jason Miller for this game.'),
  StepDataModel(title: 'You’re Booked!', subtitle: 'You’ve been added to the team roster for this game. Be ready for the Game!'),
],
          )

      ],
    ));
  }
}


// class StepperExample extends StatefulWidget {
//   const StepperExample({super.key});

//   @override
//   _StepperExampleState createState() => _StepperExampleState();
// }

// class _StepperExampleState extends State<StepperExample> {
//   int _currentStep = 0;

//   @override
//   Widget build(BuildContext context) {
//     return Stepper(
//   currentStep: _currentStep,
 
//   onStepTapped: (index) {
//     setState(() {
//       _currentStep = index;
//     });
//   },
//   controlsBuilder: (BuildContext context, ControlsDetails details) {
//     return SizedBox.shrink(); // hides the Continue and Cancel buttons
//   },
//   steps: [
//     Step(
//       title: Text('Step 1'),
//       content: Text('First step content'),
     
//       isActive: true,
//     ),
//     Step(
//       title: Text('Step 2'),
//       content: Text('Second step content'),
//       isActive: true,
//     ),
//     Step(
//       title: Text('Step 3'),
//       content: Text('Third step content'),
//       isActive: true,
//     ),
//   ],
// );
   
//   }
// }


class CustomStepperExample extends StatelessWidget {


 
  final List<StepDataModel> steps ;

  const CustomStepperExample({super.key, required this.steps});

  @override
  Widget build(BuildContext context) {
    return Column(
          children: List.generate(steps.length, (index) {
            return CustomStep(data: steps[index],index: index, isFinal: steps.length-1 == index);
          }),
        )
      ;
  }
}

class CustomStep extends StatelessWidget {
  final StepDataModel data;
  final int index;
  final bool isFinal;
  const CustomStep({
    super.key,
    required this.data,
    required this.index,
    required this.isFinal
    
  });

 

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        // Step circle with number
        Column(
          children: [
            Container(
              width: 28,
              height: 28,
              alignment: Alignment.center,
              decoration: data.isActive ? BoxDecoration(
                shape: BoxShape.circle,
                color: AppColorTheme().black
              ) : BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  width: 1,
                  color: AppColorTheme().black
                )
              ),
              child: Text(
                '${index + 1}',
                style: TextStyle(color: data.isActive? Colors.white : AppColorTheme().black, fontSize: 14),
              ),
            ),
           
              if(!isFinal)
              Container(
                width: 1,
                margin: EdgeInsets.symmetric(vertical: 7),
                height: 50,
                color:  AppColorTheme().black,
              ),
          ],
        ),
        
        // Step content
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
               data.title,
                style: AppTextTheme().lightText.copyWith(
                fontSize: 16
                ),
              ),
              Text(data.subtitle, style: AppTextTheme().lightText.copyWith(
                color: AppColorTheme().black.withValues(alpha: 0.6)
              ),)
            ],
          ),
        ),
      ],
    );
  }
}
