part of 'views.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage>
    with SingleTickerProviderStateMixin {
  bool _logoAtTop = false;
  bool _showContent = false;

  @override
  void initState() {
    super.initState();
    // Start the animation after a short delay
    Future.delayed(const Duration(milliseconds: 300), () {
      setState(() {
        _logoAtTop = true;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColorTheme().primary,
      body: Stack(
        children: [
          // Logo animation from center of the screen to top center
          AnimatedAlign(
            alignment: _logoAtTop ? Alignment.topCenter : Alignment.center,
            duration: const Duration(milliseconds: 700),
            curve: Curves.easeInOut,
            onEnd: () {
              if (!_showContent) {
                setState(() {
                  _showContent = true;
                });
              }
            },
            child: Padding(
              padding: const EdgeInsets.only(top: 60), // keep top padding
              child: SvgPicture.asset(AppIcons.appIcon),
            ),
          ),
          // Main content
          if (_showContent)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: context.mHeight * 0.25,
                  ), // space for logo at top

                  Text(
                    'LOGIN',
                    style: AppTextTheme().headingText.copyWith(
                      color: AppColorTheme().white,
                      fontSize: 30,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  25.h,
                  CustomTextField(
                    hintText: 'Email',
                    keyboardType: TextInputType.emailAddress,
                    filled: true,
                    fillColor: AppColorTheme().whiteShade1,
                    hintStyle: AppTextTheme().lightText.copyWith(
                      color: AppColorTheme().grey,
                    ),
                  ),
                  16.h,
                  CustomTextField(
                    hintText: 'Password',
                    obscureText: true,
                    filled: true,
                    fillColor: AppColorTheme().whiteShade1,
                    hintStyle: AppTextTheme().lightText.copyWith(
                      color: AppColorTheme().grey,
                    ),
                  ),
                  24.h,
                  RichText(
                    text: TextSpan(
                      style: AppTextTheme().bodyText.copyWith(
                        color: AppColorTheme().grey,
                      ),
                      children: [
                        const TextSpan(
                          text:
                              'By selecting Create Account below, I agree to ',
                        ),
                        TextSpan(
                          text: 'Terms of Service',
                          style: AppTextTheme().bodyText.copyWith(
                            color: AppColorTheme().secondary,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                        const TextSpan(text: ' & '),
                        TextSpan(
                          text: 'Privacy Policy',
                          style: AppTextTheme().bodyText.copyWith(
                            color: AppColorTheme().secondary,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ],
                    ),
                  ),
                 24.h,
                  CustomElevatedButton(
                    title: 'Login',
                    width: double.infinity,
                    radius: 32,
                    onTap: () {
                      // Handle login action
                      final role = context.read<AuthenticationCubit>().state.selectedRole;
                      final Widget? page = setPageRoute(role);
                      if(page != null){
                        context.pushAndRemoveUntilPage(page);
                      }
                      
                      
                    },
                  ),
                  16.h,
                  CustomElevatedButton(
                    title: 'Create Account',
                    width: double.infinity,
                    radius: 32,
                    buttonColor: AppColorTheme().whiteShade,
                    fontColor: AppColorTheme().primary,
                    onTap: () {
                       final role = context.read<AuthenticationCubit>().state.selectedRole;
                      final Widget? page = setSignUpPageRoute(role);
                      if(page != null){
                        context.pushPage(page);
                      }
                    },
                  ),
                  24.h,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 10,
                    children: [
                      Expanded(
                        child: Divider(
                          color: AppColorTheme().white,
                          thickness: 1,
                        ),
                      ),
                      Text(
                        'OR',
                        style: AppTextTheme().bodyText.copyWith(
                          color: AppColorTheme().white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Expanded(
                        child: Divider(
                          color: AppColorTheme().white,
                          thickness: 1,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Sign Up With',
                        style: AppTextTheme().lightText.copyWith(
                          color: AppColorTheme().secondary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomElevatedButton(
                        title: 'Google',
                        radius: 32,
                        isRightSide: false,
                        buttonColor: AppColorTheme().whiteShade1,
                        fontColor: AppColorTheme().primary,
                   
                        customIcon: AppIcons.googleLogo,
                        onTap: () {
                          // Handle Google sign-in action
                        },
                      ),
                      const SizedBox(width: 16),
                      CustomElevatedButton(
                        title: 'Apple',
                        radius: 32,
                        isRightSide: false,
                        buttonColor: AppColorTheme().whiteShade1,
                        fontColor: AppColorTheme().primary,
                       
                        customIcon: AppIcons.appleLogo,
                        onTap: () {
                          // Handle Apple sign-in action
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
setSignUpPageRoute(role){
   switch (role) {
    case AuthRole.parent:
    ApiConfig.userType = "Parent";
    return CreateParentProfileView();
    case AuthRole.player18OrOver:
    case AuthRole.playerUnder18 :
    ApiConfig.userType = "Player";
    return CreateAccountView();
    case AuthRole.teamManager:
    ApiConfig.userType = "Team Manager";
    return CreateTeamManagerProfileView();
    case AuthRole.umpire:
    ApiConfig.userType = "Umpire";
    return null;
    case AuthRole.coach:
    ApiConfig.userType = "Coach";
    return null;
    
    
  }
}

setPageRoute(role){
   switch (role) {
    case AuthRole.parent:
    ApiConfig.userType = "Parent";
    return CreateParentProfileView();
    case AuthRole.player18OrOver:
    case AuthRole.playerUnder18 :
    ApiConfig.userType = "Player";
    return PlayerRootView();
    case AuthRole.teamManager:
    ApiConfig.userType = "Team Manager";
    return TeamManagerRootView();
    case AuthRole.umpire:
    ApiConfig.userType = "Umpire";
    return UmpireRootView();
    case AuthRole.coach:
    ApiConfig.userType = "Coach";
    return CoachRootView();
    
    
  }
}