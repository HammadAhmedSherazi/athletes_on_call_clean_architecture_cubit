part of 'umpire_setting.dart';
class UmpireProfileView extends StatefulWidget {
  final bool isView;
  const UmpireProfileView({super.key, this.isView = false});

  @override
  State<UmpireProfileView> createState() => _UmpireProfileViewState();
}

class _UmpireProfileViewState extends State<UmpireProfileView> {
  final List<Map<String, dynamic>> playerInfo = [
    {
      "icon": AppIcons.radiusIcon,
      "label": "Forest Hills, Queens, NY 11375 90900",
    },
    {"icon": AppIcons.baseBallIcon, "label": "Baseball"},
    {"icon": AppIcons.locationIcon, "label": "50 meter radius"},
   
    // Optional extra:
    // {"icon": Icons.link, "label": "Parent Linked"},
  ];
  List<String> certificates = ["Background Check", "NAYS Certified", "CPR/AED & First Aid Certification"];
  @override
  Widget build(BuildContext context) {
   
    // final title = role == AuthRole.teamManager? "Team Manager": "Coach";
    return CustomScreenTemplateWidget(
      title: "${ApiConfig.userType} Profile",
      child: ListView(
        padding: AppTheme().pagePadding.copyWith(bottom: 100),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: Column(
                children: [
                  Center(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      spacing: 10,
                      children: [
                        Stack(
                          alignment: Alignment.center,
                          clipBehavior: Clip.none,
                          children: [
                            Container(
                              height: 108,
                              width: 108,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                image: DecorationImage(
                                  image: NetworkImage(AppImages.userImage),
                                ),
                                border: Border.all(
                                  width: 4,
                                  color: AppColorTheme().secondary.withValues(
                                    alpha: 0.8,
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              bottom: -0,
                              child: Container(
                                height: 15,
                                alignment: Alignment.center,
                                padding: EdgeInsets.symmetric(horizontal: 10),
                                decoration: BoxDecoration(
                                  color: AppColorTheme().primary,
                                  borderRadius: BorderRadius.horizontal(
                                    left: Radius.circular(25),
                                    right: Radius.circular(25),
                                  ),
                                ),
                                child: Text(
                                  ApiConfig.userType,
                                  style: AppTextTheme().lightText.copyWith(
                                    color: AppColorTheme().white,
                                    fontSize: 10,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                        Text("John Adams", style: AppTextTheme().bodyText),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              height: 25,
                              alignment: Alignment.center,
                              padding: EdgeInsets.symmetric(horizontal: 10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.horizontal(
                                  right: Radius.circular(25),
                                  left: Radius.circular(25),
                                ),
                                color: AppColorTheme().secondary.withValues(
                                  alpha: 0.2,
                                ),
                              ),
                              child: Text(
                                "Your Account",
                                style: AppTextTheme().lightText,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  GridView.builder(
                    itemCount: playerInfo.length,
                    padding: EdgeInsets.zero,
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2, // Two columns
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 2,
                          childAspectRatio: 3, // Width : Height ratio
                        ),
                    itemBuilder: (context, index) {
                      final item = playerInfo[index];
                      return Row(
                        spacing: 6,
                        children: [
                          SvgPicture.asset(item['icon']),
                          Expanded(
                            child: Text(
                              item['label'],
                              maxLines: 2,
                              style: AppTextTheme().bodyText,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          if (item['label'] == "Parent Linked")
                            Row(
                              children: [
                                Icon(Icons.check_circle, size: 20),
                                20.w,
                              ],
                            ),
                        ],
                      );
                    },
                  ),
                  10.h,
                  CustomElevatedButton(
                    height: 40,
                    padding: EdgeInsets.zero,
                    title: widget.isView ?"Message" : "Edit",
                    buttonColor: AppColorTheme().primary,
                  ),
                ],
              ),
            ),
          ),
          10.h,
          Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: Column(
                spacing: 10,
                children: [
                  Row(
                    spacing: 5,
                    children: [
                      Icon(Icons.event_available),
                      Text(
                        "Availability",
                        style: AppTextTheme().bodyText.copyWith(
                          color: AppColorTheme().primary,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Color(0xffF3F7FF),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Game Date:",
                                style: AppTextTheme().bodyText,
                              ),
                              Text(
                                "Saturday, June 15 · 3:00 PM",
                                style: AppTextTheme().bodyText.copyWith(
                                  color: AppColorTheme().black.withValues(
                                    alpha: 0.4,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Text("• Available", style: AppTextTheme().bodyText),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          10.h,
          Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: Column(
                spacing: 10,
                children: [
                  Row(
                    spacing: 5,
                    children: [
                      Icon(Icons.badge),
                      Text(
                        "Certifications",
                        style: AppTextTheme().bodyText.copyWith(
                          color: AppColorTheme().primary,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: Color(0xffF5F5F5)
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                      Text("Certifications 1", style: AppTextTheme().lightText.copyWith(
                        color: AppColorTheme().black.withValues(alpha: 0.3)
                      ),),
                       Text("CPR/AED & First Aid Certification", style: AppTextTheme().bodyText.copyWith(
                        color: AppColorTheme().black.withValues(alpha: 0.6)
                      ),),
                      20.h,
                      Wrap(
                        spacing: 5,
                        runSpacing: 10,
                        children: List.generate(certificates.length, (index) {
                          final title = certificates[index];
                          return Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              
                              padding: EdgeInsets.only(
                                left: 7
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.horizontal(
                                  left: Radius.circular(20),
                                  right: Radius.circular(20)
                                ),
                                color: AppColorTheme().black.withValues(alpha: 0.10)
                              ),
                              child: Row(
                                children: [
                                  Text(title, style: AppTextTheme().lightText.copyWith(
                                    color: AppColorTheme().black.withValues(alpha: 0.8)
                                  ),),
                                  IconButton(
                                    padding: EdgeInsets.zero,
                                    visualDensity: const VisualDensity(
                                      horizontal: -4.0,
                                      vertical: -4.0
                                    ),
                                    onPressed: (){}, icon: Icon(Icons.cancel, color: AppColorTheme().black.withValues(alpha: 0.2), size: 20,))
                                ],
                              ),
                            ),
                          ],
                        );
                        }),
                      ),
                      10.h,
                      Text("cert1.pdf", style: AppTextTheme().lightText.copyWith(
                        color: const Color.fromARGB(255, 33, 140, 189)
                      ),),
                      10.h,
                      Row(
                        spacing: 10,
                        children: [
                          CustomElevatedButton(
                            title: "Edit",
                            height: 30,
                            padding: EdgeInsets.symmetric(
                              horizontal: 8
                            ),
                            
                            buttonColor: AppColorTheme().primary,
                            materialIcon: Icons.edit,
                          ),
                          CustomElevatedButton(
                            title: "Delete",
                            height: 30,
                            padding: EdgeInsets.symmetric(
                              horizontal: 8
                            ),
                            
                          
                            materialIcon: Icons.delete,
                          )
                        ],
                      )

                  
                    ],),
                  ),
                ],
              ),
            ),
          ),
           
        ],
      ),
    );
  }
}
