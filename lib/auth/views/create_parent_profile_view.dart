part of './views.dart';

class CreateParentProfileView extends StatefulWidget {
  const CreateParentProfileView({super.key});

  @override
  State<CreateParentProfileView> createState() => _CreateParentProfileViewState();
}

class _CreateParentProfileViewState extends State<CreateParentProfileView> {
  @override
  Widget build(BuildContext context) {
    return CustomScreenTemplateWidget(
      buttonText: "Save",
      showBottomButton: true,
      onTap: (){},
      title: "Parent Profile", child: ListView(
      padding: AppTheme().pagePadding,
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
         Text(
          "Add Player",
          style: AppTextTheme().bodyText.copyWith(
            color: AppColorTheme().black.withValues(alpha: 0.6),
          ),
        ),
        7.h,
         10.h,
        GestureDetector(
          onTap: (){
            context.pushPage(CreatePlayerProfileView());
          },
          child: CustomPaint(
            painter: DottedBorderPainter(),
            child: Container(
              height: 96,
              alignment: Alignment.center,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                spacing: 10,
                children: [
                  Icon(
                    Icons.person_add,
                    color: AppColorTheme().black.withValues(alpha: 0.4),
                  ),
                  Text(
                    'Add New Player',
                    style: AppTextTheme().bodyText.copyWith(
                      color: AppColorTheme().black.withValues(alpha: 0.4),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        14.h,
        LabeledTextField(hintText: "Enter Code", label: "Add Existing Player",)
      ],
    ));
  }
}