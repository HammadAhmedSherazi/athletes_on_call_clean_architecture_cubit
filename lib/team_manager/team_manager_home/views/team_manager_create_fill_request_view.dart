part of 'views.dart';

class TeamManagerCreateFillRequestView extends StatelessWidget {
  const TeamManagerCreateFillRequestView({super.key});

  @override
  Widget build(BuildContext context) {
    final role = context.read<AuthenticationCubit>().state.selectedRole;
    return CustomScreenTemplateWidget(
      showBottomButton: true,
      buttonText: "Post Request",
      onTap: () {},
      title: "Create Fill-In Request",
      child: GenericTabBarScreen(
        tabs: role == AuthRole.coach ? [
          TabBarDataModel(title: "Player", child: PlayerForm()),
          TabBarDataModel(title: "Umpire", child: UmpireForm()),
        
        ] : [
          TabBarDataModel(title: "Player", child: PlayerForm()),
          TabBarDataModel(title: "Umpire", child: UmpireForm()),
          TabBarDataModel(title: "Coach", child: CoachForm()),
        ],
      ),
    );
  }
}

class PlayerForm extends StatefulWidget {
  const PlayerForm({super.key});

  @override
  State<PlayerForm> createState() => _PlayerFormState();
}

class _PlayerFormState extends State<PlayerForm> {
 List<String> positions = ["Pitcher", "Catcher", "1st Base", "2nd Base", "Utility"];
List<String> selectedPositions = [];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: AppTheme().pagePadding.copyWith(top: 0, bottom: 100),
      children: [
        Text(
          "Game Information",
          style: AppTextTheme().bodyText.copyWith(fontSize: 16),
        ),
        10.h,
        LabeledTextField(label: "Title", hintText: "Enter a title"),
        LabeledTextField(
          label: "Description",
          minline: 3,
          maxline: 3,
          hintText: "Enter a description",
        ),
        LabelDropDownWidget(
          label: "Sports",
          hintText: "Select a sport",
          options: [
            CustomDropDownOption(value: "softball", displayOption: "Softball"),
            CustomDropDownOption(value: "baseball", displayOption: "Baseball"),
          ],
          onChanged: (value) => {},
        ),
       LabelDatePicker(
          label: "Game Date",
          hintText: "Select a game date",
          onDateSelected: (date) {},
        ),
         LabelTimePicker(label: "Time", hintText: "Select a time", onTimeSelected: (time){}, initialTime: TimeOfDay.now(),),
        LabeledTextField(
          label: "Location",
          hintText: "Set a location",
          readOnly: true,
          onTap: () {},
          suffixIcon: Icon(Icons.location_on, color: AppColorTheme().grey),
        ),
        Text(
          "Player Requirements",
          style: AppTextTheme().bodyText.copyWith(fontSize: 16),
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
        
       LabelTextMultipleSelectWidget(label: "Position", hintText: "Select a positions", selectedItems: selectedPositions, options: positions, itemLabel: (item) => item, onChanged: (updatedList) {
    setState(() => selectedPositions = updatedList);
  },),
        
        LabelDropDownWidget(
          label: "Gender",
          hintText: "Select a gender",
          options: [
            CustomDropDownOption(value: "male", displayOption: "Male"),
            CustomDropDownOption(value: "female", displayOption: "Female"),
          ],
          onChanged: (value) => {},
        ),
        LabeledTextField(label: "Quantity", hintText: "Enter a quantity"),
      ],
    );
  }
}

class UmpireForm extends StatefulWidget {
  const UmpireForm({super.key});

  @override
  State<UmpireForm> createState() => _UmpireFormState();
}

class _UmpireFormState extends State<UmpireForm> {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: AppTheme().pagePadding.copyWith(top: 0, bottom: 100),
      children: [
        Text(
          "Game Information",
          style: AppTextTheme().bodyText.copyWith(fontSize: 16),
        ),
        10.h,
        LabeledTextField(label: "Title", hintText: "Enter a title"),
        LabeledTextField(
          label: "Description",
          minline: 3,
          maxline: 3,
          hintText: "Enter a description",
        ),
        LabelDropDownWidget(
          label: "Sports",
          hintText: "Select a sport",
          options: [
            CustomDropDownOption(value: "softball", displayOption: "Softball"),
            CustomDropDownOption(value: "baseball", displayOption: "Baseball"),
          ],
          onChanged: (value) => {},
        ),
        LabelDropDownWidget(
          label: "Listing Type",
          hintText: "Select a listing type",
          options: [
            CustomDropDownOption(value: "friendly", displayOption: "Friendly"),
            CustomDropDownOption(
              value: "tournment",
              displayOption: "Tournment",
            ),
          ],
          onChanged: (value) => {},
        ),
        Text.rich(
          TextSpan(
            style: AppTextTheme().bodyText.copyWith(
              color: AppColorTheme().black.withValues(alpha: 0.6),
            ),
            children: [
              TextSpan(text: "Ground Image "),
              TextSpan(
                text: "(Optional)",
                style: AppTextTheme().bodyText.copyWith(
                  color: AppColorTheme().black.withValues(alpha: 0.3),
                ),
              ),
            ],
          ),
        ),
        10.h,
        CustomPaint(
          painter: DottedBorderPainter(),
          child: Container(
            height: 96,
            alignment: Alignment.center,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 10,
              children: [
                Icon(
                  Icons.image,
                  color: AppColorTheme().black.withValues(alpha: 0.4),
                ),
                Text(
                  'Upload MP4, upto 10MB',
                  style: AppTextTheme().bodyText.copyWith(
                    color: AppColorTheme().black.withValues(alpha: 0.4),
                  ),
                ),
              ],
            ),
          ),
        ),
        17.h,
        LabelDatePicker(
          label: "Game Date",
          hintText: "Select a game date",
          onDateSelected: (date) {},
        ),
         LabelTimePicker(label: "Time", hintText: "Select a time", onTimeSelected: (time){}, initialTime: TimeOfDay.now(),),
        LabeledTextField(
          label: "Location",
          hintText: "Set a location",
          readOnly: true,
          onTap: () {},
          suffixIcon: Icon(Icons.location_on, color: AppColorTheme().grey),
        ),
        Text(
          "Umpire Requirements",
          style: AppTextTheme().bodyText.copyWith(fontSize: 16),
        ),
        10.h,

        LabeledTextField(label: "Quantity", hintText: "Enter a quantity"),
        LabelDropDownWidget(
          label: "Experience Level",
          hintText: "Select a experience level",
          options: [
            CustomDropDownOption(
              value: "intermediate",
              displayOption: "Intermediate",
            ),
            CustomDropDownOption(
              value: "mid-level",
              displayOption: "Mid Level",
            ),
            CustomDropDownOption(value: "senior", displayOption: "Senior"),
          ],
          onChanged: (value) => {},
        ),
        LabelDropDownWidget(
          label: "Gender",
          hintText: "Select a gender",
          options: [
            CustomDropDownOption(value: "male", displayOption: "Male"),
            CustomDropDownOption(value: "female", displayOption: "Female"),
          ],
          onChanged: (value) => {},
        ),
        Row(
          children: [
            Expanded(child: Text("Certification Required")),
            Transform.scale(
              scale: 0.8,
              child: Switch.adaptive(
              value: false,
              onChanged: (value) {},
              padding: EdgeInsets.zero,
              
              trackColor: WidgetStatePropertyAll(AppColorTheme().secondary),
            ),
            ),
          ],
        ),
      ],
    );
  }
}

class CoachForm extends StatefulWidget {
  const CoachForm({super.key});

  @override
  State<CoachForm> createState() => _CoachFormState();
}

class _CoachFormState extends State<CoachForm> {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: AppTheme().pagePadding.copyWith(top: 0, bottom: 100),
      children: [
        Text(
          "Game Information",
          style: AppTextTheme().bodyText.copyWith(fontSize: 16),
        ),
        10.h,
        LabeledTextField(label: "Title", hintText: "Enter a title"),
        LabeledTextField(
          label: "Description",
          minline: 3,
          maxline: 3,
          hintText: "Enter a description",
        ),
        LabelDropDownWidget(
          label: "Sports",
          hintText: "Select a sport",
          options: [
            CustomDropDownOption(value: "softball", displayOption: "Softball"),
            CustomDropDownOption(value: "baseball", displayOption: "Baseball"),
          ],
          onChanged: (value) => {},
        ),
        LabelDropDownWidget(
          label: "Listing Type",
          hintText: "Select a listing type",
          options: [
            CustomDropDownOption(value: "trial", displayOption: "trial"),
           
            CustomDropDownOption(value: "friendly", displayOption: "Friendly"),
            CustomDropDownOption(
              value: "tournment",
              displayOption: "Tournment",
            ),
          ],
          onChanged: (value) => {},
        ),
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
        LabelDropDownWidget(
          label: "Coach Contract",
          hintText: "Select a contract",
          options: [
            CustomDropDownOption(
              value: 'temperory',
              displayOption: 'Temperory',
            ),
            CustomDropDownOption(
              value: 'permanent',
              displayOption: 'Permanent',
            )
          ],
          onChanged: (value) => {},
        ),
        LabelDropDownWidget(
          label: "Contract Duration",
          hintText: "Select a duration",
          options: List.generate(12, (index) {
            final item = index > 0? "${index + 1} months" :"${index + 1} month" ;
            return CustomDropDownOption(
              value: item,
              displayOption: item,
            );
          }),
          onChanged: (value) => {},
        ),
        
      LabelDatePicker(
          label: "Game Date",
          hintText: "Select a game date",
          onDateSelected: (date) {},
        ),
         LabelTimePicker(label: "Time", hintText: "Select a time", onTimeSelected: (time){}, initialTime: TimeOfDay.now(),),
       
        LabeledTextField(
          label: "Location",
          hintText: "Set a location",
          readOnly: true,
          onTap: () {},
          suffixIcon: Icon(Icons.location_on, color: AppColorTheme().grey),
        ),
        Text(
          "Coach Requirements",
          style: AppTextTheme().bodyText.copyWith(fontSize: 16),
        ),
        10.h,

       
        LabelDropDownWidget(
          label: "Coach Role",
          hintText: "Select a role",
          options: [
            CustomDropDownOption(
              value: "support coach",
              displayOption: "Support Coach",
            ),
            CustomDropDownOption(
              value: "head coach",
              displayOption: "Head Coach",
            ),
            CustomDropDownOption(
              value: "assistant coach",
              displayOption: "Assistant Coach",
            ),
          ],
          onChanged: (value) => {},
        ),
        LabelDropDownWidget(
          label: "Experience Level",
          hintText: "Select a experience level",
          options: List.generate(5, (index) {
            final level = "${index + 1}+ Years";
            return CustomDropDownOption(value: level, displayOption: level);
          }),
          onChanged: (value) => {},
        ),
        LabelDropDownWidget(
          label: "Gender",
          hintText: "Select a gender",
          options: [
            CustomDropDownOption(value: "male", displayOption: "Male"),
            CustomDropDownOption(value: "female", displayOption: "Female"),
          ],
          onChanged: (value) => {},
        ),
        LabeledTextField(hintText: "Enter a match fees", label: "Compensation (Per Match)",),
        LabeledTextField(hintText: "Note (Optional)", label: "Enter a note",),
         Row(
          children: [
            Expanded(child: Text("Certification Required")),
            Transform.scale(
              scale: 0.8,
              child: Switch.adaptive(
              value: false,
              onChanged: (value) {},
              padding: EdgeInsets.zero,
              
              trackColor: WidgetStatePropertyAll(AppColorTheme().secondary),
            ),
            ),
          ],
        ),
      ],
    );
  }
}
