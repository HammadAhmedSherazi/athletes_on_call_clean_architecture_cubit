part of 'views.dart';

class CreatePlayerProfileView extends StatefulWidget {
  const CreatePlayerProfileView({super.key});

  @override
  State<CreatePlayerProfileView> createState() =>
      _CreatePlayerProfileViewState();
}

class _CreatePlayerProfileViewState extends State<CreatePlayerProfileView> {
  DateTime? dobDate;
  DateTime? avaDate;
  File? videoFile;
  final currentYear = DateTime.now().year;
  Future<void> pickVideo() async {
    final picker = ImagePicker();

    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      builder:
          (context) => Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.videocam),
                title: const Text('Record Video'),
                onTap: () => Navigator.pop(context, ImageSource.camera),
              ),
              ListTile(
                leading: const Icon(Icons.video_library),
                title: const Text('Choose from Gallery'),
                onTap: () => Navigator.pop(context, ImageSource.gallery),
              ),
            ],
          ),
    );

    if (source == null) return;

    final pickedVideo = await picker.pickVideo(source: source);

    if (pickedVideo != null) {
      videoFile = File(pickedVideo.path);
      setState(() {});
      // print('Picked video path: ${videoFile.path}');
      // Do something with the video file
    }
  }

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
    return CustomCreateProfileScreenTemplate(
      
      steps: [
          ProfileStepDataModel(
            title: "Personal Information",
            child: personalInfoTabWidget(context),
          ),
          ProfileStepDataModel(
            title: "Sports Information",
            child: sportInfoTabWidget(context),
          ),
          ProfileStepDataModel(
            title: "General Information",
            child: generalInfoTabWidget(context),
          ),
          ProfileStepDataModel(
            title: "Additional Information",
            child: additionalInfoTabWidget(context),
          ),
        ]);
  }

  personalInfoTabWidget(BuildContext context) {
    return ListView(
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
        Center(child: ProfileImageChanger()),
        15.h,
        LabeledTextField(label: "First Name", hintText: "Enter a first name"),
        LabeledTextField(label: "Last Name", hintText: "Enter a last name"),
        LabelDropDownWidget(
          label: "Gender",
          hintText: "Select a gender",
          options: [
            CustomDropDownOption(value: "male", displayOption: "Male"),
            CustomDropDownOption(value: "female", displayOption: "Female"),
          ],
          onChanged: (value) => {},
        ),
        // LabelDropDownWidget(
        //   label: "Sports",
        //   hintText: "Select a sport",
        //   options: [
        //     CustomDropDownOption(
        //       value: "softball",
        //       displayOption: "Softball",
        //     ),
        //     CustomDropDownOption(
        //       value: "baseball",
        //       displayOption: "Baseball",
        //     ),
        //   ],
        //   onChanged: (value) => {},
        // ),
        LabelDatePicker(
          label: "Date of Birth",
          hintText: "dd/mm/yyyy",
          selectedDate: dobDate,
          onDateSelected: (date) {
            setState(() {
              dobDate = date;
            });
          },
        ),
        ],
    );
  }

  sportInfoTabWidget(BuildContext context) {
    final role = context.read<AuthenticationCubit>().state.selectedRole;
    final isUnderI8 = role == AuthRole.playerUnder18;
    return ListView(
      children: [
        // LabelDropDownWidget(
        //   label: "Sports",
        //   hintText: "Select a sport",
        //   options: [
        //     CustomDropDownOption(
        //       value: "softball",
        //       displayOption: "Softball",
        //     ),
        //     CustomDropDownOption(
        //       value: "baseball",
        //       displayOption: "Baseball",
        //     ),
        //   ],
        //   onChanged: (value) => {},
        // ),
        if (isUnderI8)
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
        LabeledTextField(label: "Team Name", hintText: "Enter a team name"),
        LabelDropDownWidget(
          label: "Throwing Hand",
          hintText: "Select a throwing hand",
          options: [
            CustomDropDownOption(value: 'left', displayOption: 'Left'),
            CustomDropDownOption(value: 'right', displayOption: 'Right'),
          ],
          onChanged: (value) => {},
        ),
        LabelDropDownWidget(
          label: "Hitting Hand",
          hintText: "Select a hitting hand",
          options: [
            CustomDropDownOption(value: 'left', displayOption: 'Left'),
            CustomDropDownOption(value: 'right', displayOption: 'Right'),
          ],
          onChanged: (value) => {},
        ),
        Text(
          "Height",
          style: AppTextTheme().bodyText.copyWith(
            color: AppColorTheme().black.withValues(alpha: 0.6),
          ),
        ),
        7.h,
        Row(
          spacing: 10,
          children: [
            Expanded(
              child: CustomDropDown(
                placeholderText: "0",
                expandIcon: Text(
                  "Ft",
                  style: AppTextTheme().bodyText.copyWith(
                    color: AppColorTheme().black.withValues(alpha: 0.30),
                  ),
                ),
                options: List.generate(
                  7,
                  (i) => CustomDropDownOption(value: "$i", displayOption: "$i"),
                ),
                onChanged: (value) => {},
              ),
            ),
            Expanded(
              child: CustomDropDown(
                placeholderText: "0",
                expandIcon: Text(
                  "In",
                  style: AppTextTheme().bodyText.copyWith(
                    color: AppColorTheme().black.withValues(alpha: 0.30),
                  ),
                ),
                options: List.generate(
                  7,
                  (i) => CustomDropDownOption(value: "$i", displayOption: "$i"),
                ),
                onChanged: (value) {},
              ),
            ),
          ],
        ),
        14.h,
        LabelDatePicker(
          selectedDate: avaDate,
          label: "Availability",
          hintText: "dd/mm/yyyy",
          onDateSelected: (date) {
            setState(() {
              avaDate = date;
            });
          },
        ),
        LabeledTextField(label: "School Name", hintText: "Enter a school name"),
        LabelDropDownWidget(
          label: "Graduation Year",
          hintText: "Select a graduation year",

          options: List.generate(200, (index) {
            final year = currentYear - index;
            return CustomDropDownOption(value: "$year", displayOption: "$year");
          }),
          onChanged: (value) => {},
          suffixIcon: Icon(
            Icons.calendar_month_outlined,
            color: AppColorTheme().grey,
          ),
        ),
        LabeledTextField(
          label: "Location Radius",
          hintText: "Set a location and radius",
          readOnly: true,
          onTap: () {
            Helpers.openBottomSheet(
              context: context,
              child: LocationRadiusSetBottomSheet(),
            );
          },
          suffixIcon: Icon(Icons.location_on, color: AppColorTheme().grey),
        ),
        Text.rich(
          TextSpan(
            style: AppTextTheme().bodyText.copyWith(
              color: AppColorTheme().black.withValues(alpha: 0.6),
            ),
            children: [
              TextSpan(text: "Highlight Video "),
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
        LabeledTextField(
          labelWidget: Text.rich(
            TextSpan(
              style: AppTextTheme().bodyText.copyWith(
                color: AppColorTheme().black.withValues(alpha: 0.6),
              ),
              children: [
                TextSpan(text: "Portfolio Link "),
                TextSpan(
                  text: "(Optional)",
                  style: AppTextTheme().bodyText.copyWith(
                    color: AppColorTheme().black.withValues(alpha: 0.3),
                  ),
                ),
              ],
            ),
          ),
          hintText: "Enter a portfolio link",
        ),
        LabeledTextField(
          label: "Emergency Contact",
          hintText: "Enter an emergency contact number",
          keyboardType: TextInputType.number,
        ),
        LabeledTextField(
          label: "Medical Information",
          hintText: "Enter a medical information",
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
    );
  }

  generalInfoTabWidget(BuildContext context) {
    return ListView(
      children: [
        LabeledTextField(label: "School Name", hintText: "Enter a school name"),
        LabelDropDownWidget(
          label: "Graduation Year",
          hintText: "Select a graduation year",

          options: List.generate(200, (index) {
            final year = currentYear - index;
            return CustomDropDownOption(value: "$year", displayOption: "$year");
          }),
          onChanged: (value) => {},
          suffixIcon: Icon(
            Icons.calendar_month_outlined,
            color: AppColorTheme().grey,
          ),
        ),
        LabeledTextField(
          label: "Location Radius",
          hintText: "Set a location and radius",
          readOnly: true,
          onTap: () {
            Helpers.openBottomSheet(
              context: context,
              child: LocationRadiusSetBottomSheet(),
            );
          },
          suffixIcon: Icon(Icons.location_on, color: AppColorTheme().grey),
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
    );
  }

  additionalInfoTabWidget(BuildContext context) {
    return ListView(
      children: [
        Text.rich(
          TextSpan(
            style: AppTextTheme().bodyText.copyWith(
              color: AppColorTheme().black.withValues(alpha: 0.6),
            ),
            children: [
              TextSpan(text: "Highlight Video "),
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
        LabeledTextField(
          labelWidget: Text.rich(
            TextSpan(
              style: AppTextTheme().bodyText.copyWith(
                color: AppColorTheme().black.withValues(alpha: 0.6),
              ),
              children: [
                TextSpan(text: "Game Changer Link "),
                TextSpan(
                  text: "(Optional)",
                  style: AppTextTheme().bodyText.copyWith(
                    color: AppColorTheme().black.withValues(alpha: 0.3),
                  ),
                ),
              ],
            ),
          ),
          hintText: "Enter a game changer link",
        ),
        LabeledTextField(
          label: "Emergency Contact Person",
          hintText: "Enter a contact person name",
          keyboardType: TextInputType.number,
        ),
        LabeledTextField(
          label: "Emergency Contact Number",
          hintText: "Enter a contact number",
        ),
      ],
    );
  }
}

class LocationRadiusSetBottomSheet extends StatefulWidget {
  const LocationRadiusSetBottomSheet({super.key});

  @override
  State<LocationRadiusSetBottomSheet> createState() =>
      _LocationRadiusSetBottomSheetState();
}

class _LocationRadiusSetBottomSheetState
    extends State<LocationRadiusSetBottomSheet> {
  late final TextEditingController locationTextEditController;
  num radius = 0.0;

  @override
  void initState() {
    locationTextEditController = TextEditingController(
      text: "Forest Hills, Queens, NY 11375",
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return CustomModalWidget(
      title: "Location",
      buttonText: "Done",

      onTap: () {
        context.popPage();
      },
      children: [
        Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 20, vertical: 10),
          child: Text(
            "Set where you are and how far you're willing to travel for playing games.",
            textAlign: TextAlign.center,
            style: AppTextTheme().bodyText.copyWith(
              fontSize: 18,
              color: AppColorTheme().black.withValues(alpha: 0.6),
            ),
          ),
        ),
        10.h,
        LabeledTextField(
          label: "Your Location",
          hintText: "Enter your address",
          controller: locationTextEditController,
        ),

        Text.rich(
          TextSpan(
            style: AppTextTheme().bodyText.copyWith(
              color: AppColorTheme().black.withValues(alpha: 0.6),
            ),
            children: [
              TextSpan(text: "Radius "),
              TextSpan(
                text: "(Miles)",
                style: AppTextTheme().bodyText.copyWith(
                  color: AppColorTheme().black.withValues(alpha: 0.3),
                ),
              ),
            ],
          ),
        ),
        DottedSlider(),
        10.h,
        SizedBox(
          height: 144,
          width: double.infinity,
          child: CustomGoogleMapWidget(),
        ),
      ],
    );
  }
}

class DottedSlider extends StatefulWidget {
  const DottedSlider({super.key});

  @override
  _DottedSliderState createState() => _DottedSliderState();
}

class _DottedSliderState extends State<DottedSlider> {
  double _value = 25;

  @override
  Widget build(BuildContext context) {
    const min = 5;
    const max = 50;
    const divisions = 9; // 10 steps => 9 divisions between them

    final labels = List.generate(10, (index) => (min + index * 5).toString());

    return Column(
      children: [
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: AppColorTheme().primary,
            inactiveTrackColor: AppColorTheme().primary.withValues(alpha: 0.2),
            trackHeight: 8.0,
            thumbColor: AppColorTheme().primary,
            overlayColor: Colors.transparent,
            valueIndicatorColor: AppColorTheme().primary,
            inactiveTickMarkColor: AppColorTheme().white.withValues(alpha: 0.2),
            activeTickMarkColor: AppColorTheme().white.withValues(alpha: 0.2),
            tickMarkShape: RoundSliderTickMarkShape(tickMarkRadius: 3.0),
            thumbShape: RoundSliderThumbShape(enabledThumbRadius: 15.0),
            padding: EdgeInsets.symmetric(horizontal: 0.0, vertical: 5),
          ),
          child: Slider(
            value: _value,
            min: min.toDouble(),
            max: max.toDouble(),
            divisions: divisions,
            // label: _value.round().toString(),
            onChanged: (value) {
              setState(() {
                _value = value;
              });
            },
          ),
        ),

        /// Label scale below the slider
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children:
              labels.map((label) {
                return Text(
                  label,
                  style: AppTextTheme().bodyText.copyWith(
                    color: AppColorTheme().black.withValues(alpha: 0.3),
                  ),
                );
              }).toList(),
        ),
      ],
    );
  }
}

class DottedBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint =
        Paint()
          ..color = Colors.black.withValues(alpha: 0.1)
          ..strokeWidth = 1
          ..style = PaintingStyle.stroke;

    final RRect rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0.5, 0.5, size.width - 1, size.height - 1),
      const Radius.circular(8),
    );

    const double dashWidth = 10;
    const double dashSpace = 3;

    final Path path = Path()..addRRect(rrect);
    final PathMetrics metrics = path.computeMetrics();
    for (final metric in metrics) {
      double distance = 0;
      while (distance < metric.length) {
        final segment = metric.extractPath(distance, distance + dashWidth);
        canvas.drawPath(segment, paint);
        distance += dashWidth + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
