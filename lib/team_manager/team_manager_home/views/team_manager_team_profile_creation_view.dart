part of 'views.dart';

class TeamManagerTeamProfileCreationView extends StatefulWidget {
  const TeamManagerTeamProfileCreationView({super.key});

  @override
  State<TeamManagerTeamProfileCreationView> createState() => _TeamManagerTeamProfileCreationViewState();
}

class _TeamManagerTeamProfileCreationViewState extends State<TeamManagerTeamProfileCreationView> {

  final List<CustomDropDownOption> usCities = [
    CustomDropDownOption(value: 'new_york', displayOption: 'New York'),
    CustomDropDownOption(value: 'los_angeles', displayOption: 'Los Angeles'),
    CustomDropDownOption(value: 'chicago', displayOption: 'Chicago'),
    CustomDropDownOption(value: 'houston', displayOption: 'Houston'),
    CustomDropDownOption(value: 'phoenix', displayOption: 'Phoenix'),
    CustomDropDownOption(value: 'philadelphia', displayOption: 'Philadelphia'),
    CustomDropDownOption(value: 'san_antonio', displayOption: 'San Antonio'),
    CustomDropDownOption(value: 'san_diego', displayOption: 'San Diego'),
    CustomDropDownOption(value: 'dallas', displayOption: 'Dallas'),
    CustomDropDownOption(value: 'san_jose', displayOption: 'San Jose'),
  ];
  final List<CustomDropDownOption> usStates = [
  CustomDropDownOption(value: 'AL', displayOption: 'Alabama'),
  CustomDropDownOption(value: 'AK', displayOption: 'Alaska'),
  CustomDropDownOption(value: 'AZ', displayOption: 'Arizona'),
  CustomDropDownOption(value: 'AR', displayOption: 'Arkansas'),
  CustomDropDownOption(value: 'CA', displayOption: 'California'),
  CustomDropDownOption(value: 'CO', displayOption: 'Colorado'),
  CustomDropDownOption(value: 'CT', displayOption: 'Connecticut'),
  CustomDropDownOption(value: 'DE', displayOption: 'Delaware'),
  CustomDropDownOption(value: 'FL', displayOption: 'Florida'),
  CustomDropDownOption(value: 'GA', displayOption: 'Georgia'),
  CustomDropDownOption(value: 'HI', displayOption: 'Hawaii'),
  CustomDropDownOption(value: 'ID', displayOption: 'Idaho'),
  CustomDropDownOption(value: 'IL', displayOption: 'Illinois'),
  CustomDropDownOption(value: 'IN', displayOption: 'Indiana'),
  CustomDropDownOption(value: 'IA', displayOption: 'Iowa'),
  CustomDropDownOption(value: 'KS', displayOption: 'Kansas'),
  CustomDropDownOption(value: 'KY', displayOption: 'Kentucky'),
  CustomDropDownOption(value: 'LA', displayOption: 'Louisiana'),
  CustomDropDownOption(value: 'ME', displayOption: 'Maine'),
  CustomDropDownOption(value: 'MD', displayOption: 'Maryland'),
  CustomDropDownOption(value: 'MA', displayOption: 'Massachusetts'),
  CustomDropDownOption(value: 'MI', displayOption: 'Michigan'),
  CustomDropDownOption(value: 'MN', displayOption: 'Minnesota'),
  CustomDropDownOption(value: 'MS', displayOption: 'Mississippi'),
  CustomDropDownOption(value: 'MO', displayOption: 'Missouri'),
  CustomDropDownOption(value: 'MT', displayOption: 'Montana'),
  CustomDropDownOption(value: 'NE', displayOption: 'Nebraska'),
  CustomDropDownOption(value: 'NV', displayOption: 'Nevada'),
  CustomDropDownOption(value: 'NH', displayOption: 'New Hampshire'),
  CustomDropDownOption(value: 'NJ', displayOption: 'New Jersey'),
  CustomDropDownOption(value: 'NM', displayOption: 'New Mexico'),
  CustomDropDownOption(value: 'NY', displayOption: 'New York'),
  CustomDropDownOption(value: 'NC', displayOption: 'North Carolina'),
  CustomDropDownOption(value: 'ND', displayOption: 'North Dakota'),
  CustomDropDownOption(value: 'OH', displayOption: 'Ohio'),
  CustomDropDownOption(value: 'OK', displayOption: 'Oklahoma'),
  CustomDropDownOption(value: 'OR', displayOption: 'Oregon'),
  CustomDropDownOption(value: 'PA', displayOption: 'Pennsylvania'),
  CustomDropDownOption(value: 'RI', displayOption: 'Rhode Island'),
  CustomDropDownOption(value: 'SC', displayOption: 'South Carolina'),
  CustomDropDownOption(value: 'SD', displayOption: 'South Dakota'),
  CustomDropDownOption(value: 'TN', displayOption: 'Tennessee'),
  CustomDropDownOption(value: 'TX', displayOption: 'Texas'),
  CustomDropDownOption(value: 'UT', displayOption: 'Utah'),
  CustomDropDownOption(value: 'VT', displayOption: 'Vermont'),
  CustomDropDownOption(value: 'VA', displayOption: 'Virginia'),
  CustomDropDownOption(value: 'WA', displayOption: 'Washington'),
  CustomDropDownOption(value: 'WV', displayOption: 'West Virginia'),
  CustomDropDownOption(value: 'WI', displayOption: 'Wisconsin'),
  CustomDropDownOption(value: 'WY', displayOption: 'Wyoming'),
];
  @override
  Widget build(BuildContext context) {
    return CustomScreenTemplateWidget(
      title: "Team Profile",
      showBottomButton: true,
      buttonText: "Save",
      onTap: (){
        context.popPage();
      },
      child: ListView(
        padding: AppTheme().pagePadding.copyWith(
          bottom: 100
        ),
        children: [
          Center(
            child: Text(
              "Upload Your Image",
              style: AppTextTheme().bodyText.copyWith(
                color: AppColorTheme().black.withValues(alpha: 0.6),
              ),
            ),
          ),
          7.h,
          Center(child: ProfileImageChanger(
            profileUrl: AppImages.teamLogoIcon,
          )),
          15.h,
          LabeledTextField(label: "Team name", hintText: "Enter a team name"),
           LabelDropDownWidget(
            label: "Sports",
            hintText: "Select a sport",
            options: [
              CustomDropDownOption(
                value: "softball",
                displayOption: "Softball",
              ),
              CustomDropDownOption(
                value: "baseball",
                displayOption: "Baseball",
              ),
            ],
            onChanged: (value) => {},
          ),  
          LabeledTextField(label: "School Affiliation (optional)", hintText: "Enter a school affiliation details"),
          //  Text(
          //   "U Level",
          //   style: AppTextTheme().bodyText.copyWith(
          //     color: AppColorTheme().black.withValues(alpha: 0.6),
          //   ),
          // ),
          // 7.h,
          // Row(
          //   spacing: 10,
          //   children: [
          //     Expanded(
          //       child: CustomDropDown(
          //         placeholderText: "0",
          //         expandIcon: Text(
          //           "Min",
          //           style: AppTextTheme().bodyText.copyWith(
          //             color: AppColorTheme().black.withValues(alpha: 0.30),
          //           ),
          //         ),
          //         options: List.generate(
          //           7,
          //           (i) =>
          //               CustomDropDownOption(value: "$i", displayOption: "$i"),
          //         ),
          //         onChanged: (value) => {},
          //       ),
          //     ),
          //     Expanded(
          //       child: CustomDropDown(
          //         placeholderText: "0",
          //         expandIcon: Text(
          //           "Max",
          //           style: AppTextTheme().bodyText.copyWith(
          //             color: AppColorTheme().black.withValues(alpha: 0.30),
          //           ),
          //         ),
          //         options: List.generate(
          //           7,
          //           (i) =>
          //               CustomDropDownOption(value: "$i", displayOption: "$i"),
          //         ),
          //         onChanged: (value) {},
          //       ),
          //     ),
          //   ],
          // ),
          // 14.h,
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
            label: "City",
            hintText: "Select your city",
            options: usCities,
            onChanged: (value) {
              // print('Selected city value: $value');
              // Do something with the selected city
            },
          ),
          LabelDropDownWidget(
  label: "State",
  hintText: "Select your state",
  options: usStates,
  onChanged: (value) {
    print('Selected state: $value');
    // Use selected state
  },
),
          LabeledTextField(label: "Zip Code", hintText: "Enter a zip code"),
        ],

      ),
    );
  }
}
