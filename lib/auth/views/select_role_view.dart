part of 'views.dart';

class SelectRoleView extends StatefulWidget {
  const SelectRoleView({super.key});

  @override
  State<SelectRoleView> createState() => _SelectRoleViewState();
}

class _SelectRoleViewState extends State<SelectRoleView> {
  int selectIndex = -1;
  final List<SelectRoleDataModel> roles = [
    SelectRoleDataModel(
      image: AppImages.playerRoleImage,
      selectImage: AppImages.playerSelectRoleImage,
      title: "Player",
    ),
    SelectRoleDataModel(
      image: AppImages.parentRoleImage,
      selectImage: AppImages.parentSelectRoleImage,
      title: "Parent",
    ),
    SelectRoleDataModel(
      image: AppImages.coachRoleImage,
      selectImage: AppImages.coachSelectRoleImage,
      title: "Coach",
    ),
    SelectRoleDataModel(
      image: AppImages.teamManagerRoleImage,
      selectImage: AppImages.teamManagerSelectRoleImage,
      title: "Team Manager",
    ),
    SelectRoleDataModel(
      image: AppImages.umpireRoleImage,
      selectImage: AppImages.umpireSelectRoleImage,
      title: "Umpire",
    ),
  ];
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Padding(
        padding: EdgeInsetsGeometry.fromLTRB(
          AppTheme.horizontalPadding,
          AppTheme.horizontalPadding,
          AppTheme.horizontalPadding,
          AppTheme.bottomPadding,
        ),
        child: CustomElevatedButton(
          onTap: () {
            if (selectIndex != -1) {
              context.pushReplacementPage(LoginPage());
            }
          },
          buttonColor:
              selectIndex != -1
                  ? AppColorTheme().secondary
                  : AppColorTheme().secondary.withValues(alpha: 0.5),
          title: "Next",
        ),
      ),
      backgroundColor: AppColorTheme().primary,
      body: ListView(
        padding: EdgeInsets.symmetric(
          horizontal: AppTheme.horizontalPadding,
          vertical: AppTheme.horizontalPadding,
        ),
        children: [
          50.h,
          SvgPicture.asset(AppIcons.appIcon, width: 101),
          10.h,
          Center(
            child: Text(
              "Select Your Role",
              style: AppTextTheme().subHeadingText.copyWith(
                color: Colors.white,
              ),
            ),
          ),
          8.h,
          Center(
            child: Text(
              "Choose your desired role",
              style: AppTextTheme().bodyText.copyWith(color: Colors.white),
            ),
          ),
          20.h,

          // 🌟 Dynamic role grid:
          ..._buildRoleGrid(),
        ],
      ),
    );
  }

  List<Widget> _buildRoleGrid() {
    List<Widget> rows = [];

    for (int i = 0; i < roles.length; i += 2) {
      if (i + 1 < roles.length) {
        rows.add(
          Row(
            children: [
              Expanded(child: _buildRoleItem(i)),
              SizedBox(width: 30),
              Expanded(child: _buildRoleItem(i + 1)),
            ],
          ),
        );
      } else {
        rows.add(Center(child: _buildRoleItem(i, width: 150)));
      }

      if (i + 2 < roles.length) {
        rows.add(30.h);
      }
    }

    return rows;
  }

  Widget _buildRoleItem(int index, {double? width}) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectIndex = index;
        });
        if (index == 0) {
          Helpers.openBottomSheet(context: context, child: AgePickerBottomSheet());
        }
        else{
          context.read<AuthenticationCubit>().changeRole(setRole(roles[selectIndex].title));
        }
      },
      child: RoleDisplayWidget(
        role: roles[index],
        isSelect: selectIndex == index,
        width: width,
      ),
    );
  }
}

class RoleDisplayWidget extends StatelessWidget {
  final bool isSelect;
  final double? width;
  const RoleDisplayWidget({
    super.key,
    required this.role,
    this.isSelect = false,
    this.width,
  });

  final SelectRoleDataModel role;

  @override
  Widget build(BuildContext context) {
    return isSelect
        ? Container(
          padding: EdgeInsets.all(2),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColorTheme().white),
          ),
          child: Container(
            height: 170,
            width: width,
            decoration: BoxDecoration(
              color: Colors.grey,
              borderRadius: BorderRadius.circular(10),
              image: DecorationImage(
                image: AssetImage(isSelect ? role.selectImage : role.image),
                fit: BoxFit.cover,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  role.title,
                  style: AppTextTheme().subHeadingText.copyWith(
                    color: AppColorTheme().white,
                  ),
                ),
                10.h,
              ],
            ),
          ),
        )
        : Container(
          height: 170,
          width: width,
          decoration: BoxDecoration(
            color: Colors.grey,
            borderRadius: BorderRadius.circular(10),
            image: DecorationImage(
              image: AssetImage(isSelect ? role.selectImage : role.image),
              fit: BoxFit.cover,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                role.title,
                style: AppTextTheme().subHeadingText.copyWith(
                  color: AppColorTheme().white,
                ),
              ),
              10.h,
            ],
          ),
        );
  }
}

class AgePickerBottomSheet extends StatefulWidget {
  const AgePickerBottomSheet({super.key});

  @override
  State<AgePickerBottomSheet> createState() => _AgePickerBottomSheetState();
}

class _AgePickerBottomSheetState extends State<AgePickerBottomSheet> {
  DateTime? selectedDate;
  int calculatedAge = 0;

  

  int _calculateAge(DateTime dob) {
    final now = DateTime.now();
    int age = now.year - dob.year;
    if (now.month < dob.month ||
        (now.month == dob.month && now.day < dob.day)) {
      age--;
    }
    return age;
  }

  @override
  Widget build(BuildContext context) {
    return CustomModalWidget(
      title: "Select Your Age",
      buttonText: "Next",
      isEnable: calculatedAge != 0,
      onTap: () {
        context.read<AuthenticationCubit>().changeRole(calculatedAge> 18 ? AuthRole.player18OrOver : AuthRole.playerUnder18);
        context.pushReplacementPage(LoginPage());
        
      },
      children: [
        Center(
          child: Text(
            "$calculatedAge",
            style: AppTextTheme().subHeadingText.copyWith(
              fontSize: 42,
              color: AppColorTheme().primary,
            ),
          ),
        ),
        10.h,
        Container(
          alignment: Alignment.center,
          padding: EdgeInsets.symmetric(
            horizontal: 20
          ),
          child: Text(
            "Kindly select your age first in order to continue",
            textAlign: TextAlign.center,
            style: AppTextTheme().bodyText.copyWith(
              color: AppColorTheme().black.withValues(alpha: 0.60),
            ),
          ),
        ),
        20.h,
        LabelDatePicker(label: "Date Of Birth", hintText: "dd/mm/yyyy", onDateSelected: (date){
          if(date != null){
            calculatedAge = _calculateAge(date);
            selectedDate = date;
            setState(() {
              
            });
          }
          
        },selectedDate: selectedDate,),
       
      ],
    );
  }
}
setRole(String role){
  switch (role) {
    case "Parent":
    return AuthRole.parent;
    case "Coach":
    return AuthRole.coach;
    case "Team Manager":
    return AuthRole.teamManager;
    case "Umpire":
    return AuthRole.umpire;
  }
}