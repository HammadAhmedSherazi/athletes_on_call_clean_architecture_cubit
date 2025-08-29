part of 'views.dart';

class TeamRoasterView extends StatefulWidget {
  const TeamRoasterView({super.key});

  @override
  State<TeamRoasterView> createState() => _TeamRoasterViewState();
}

class _TeamRoasterViewState extends State<TeamRoasterView> {
  bool isEdit = false;
  void openRemoveTeamPlayerDialog(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (context) => Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Container(
              height: 184,
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 30
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Do want to remove this player, you cannot undo this action",
                    style: AppTextTheme().lightText.copyWith(fontSize: 16),
                    textAlign: TextAlign.center,
                  ),

                  Row(
                    spacing: 10,
                    children: [
                      Expanded(
                        child: CustomElevatedButton(
                          title: "Yes",
                          onTap: () {
                            context.popPage();
                          },
                          height: 50,
                          padding: EdgeInsets.zero,
                          buttonColor: AppColorTheme().primary,
                        ),
                      ),
                      Expanded(
                        child: CustomElevatedButton(
                          title: "No",
                          height: 50,
                          onTap: () {
                            context.popPage();
                          },
                          padding: EdgeInsets.zero,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CustomScreenTemplateWidget(
      title: "Team Roaster",
      showBottomButton: true,
      showBackButton: true,
      onTap: () {
        if (isEdit) {
          isEdit = false;
          setState(() {});
        } else {
          context.pushPage(TeamManagerCreateFillRequestView());
        }
      },
      buttonText: isEdit ? "Save" : "Create Fill-In Request",
      child: Padding(
        padding: AppTheme().pagePadding,
        child: Column(
          children: [
            CustomTextField(
              prefixIcon: Padding(
                padding: const EdgeInsets.all(10.0),
                child: SvgPicture.asset(AppIcons.navSearchIcon),
              ),
              hintText: "Search",
            ),
            if (!isEdit) ...[
              15.h,
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  CustomElevatedButton(
                    onTap: () {
                      isEdit = !isEdit;
                      setState(() {});
                    },
                    height: 30,
                    padding: EdgeInsets.symmetric(horizontal: 15),
                    buttonColor: AppColorTheme().primary,
                    title: "Edit",
                    materialIcon: Icons.edit,
                  ),
                ],
              ),
            ],

            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.symmetric(vertical: 10),
                itemBuilder: (context, index) {
                  return isEdit
                      ? Row(
                        spacing: 10,
                        children: [
                          Expanded(child: TeamRoasterWidget()),
                          GestureDetector(
                            onTap: () {
                              openRemoveTeamPlayerDialog(context);
                            },
                            child: Container(
                              height: 55,
                              width: 55,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: AppColorTheme().primary,
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Icon(
                                Icons.delete,
                                color: AppColorTheme().white,
                              ),
                            ),
                          ),
                        ],
                      )
                      : TeamRoasterWidget();
                },
                separatorBuilder: (context, index) => 5.h,
                itemCount: 5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TeamRoasterWidget extends StatelessWidget {
  const TeamRoasterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        visualDensity: VisualDensity(vertical: -4.0),
        leading: UserProfileImageWidget(imageUrl: ""),
        title: Text("John Adams"),
        subtitle: Text("Midfielder · U12"),
        subtitleTextStyle: AppTextTheme().bodyText.copyWith(
          color: AppColorTheme().black.withValues(alpha: 0.3),
        ),
        trailing: Text(
          "Active",
          style: AppTextTheme().bodyText.copyWith(color: Color(0xff0B8100)),
        ),
      ),
    );
  }
}
