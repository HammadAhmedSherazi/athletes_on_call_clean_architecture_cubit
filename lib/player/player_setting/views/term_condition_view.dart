part of 'views.dart';

class TermConditionView extends StatefulWidget {
  const TermConditionView({super.key});

  @override
  State<TermConditionView> createState() => _TermConditionViewState();
}

class _TermConditionViewState extends State<TermConditionView> {
  @override
  Widget build(BuildContext context) {
    return CustomScreenTemplateWidget(title: "Terms & Conditions", child: 
    ListView(
      padding: AppTheme().pagePadding,
      children: [
        Text("Terms & Conditions (Sample – Placeholder Only) Acceptance of Terms  By accessing or using this application, you agree to be bound by these terms and all applicable rules. User Accounts  You are responsible for maintaining the confidentiality of your login credentials and all activities under your account. Use of Service  You agree not to misuse the platform in any way. This includes, but is not limited to, impersonation, posting false information, or bypassing app limitations. Session Bookings  Any confirmed booking or commitment made through the app must be honored. Failure to attend without prior cancellation may result in account restrictions. Content Ownership  All content uploaded by users (e.g., videos, documents) remains their property, but the platform may display or distribute it within its ecosystem for visibility purposes. Account Suspension  We reserve the right to suspend or remove any account that violates the integrity or safety of the platform. Modifications  Terms may be updated at any time. Your continued use after changes signifies acceptance.", style: AppTextTheme().bodyText.copyWith(
          color: AppColorTheme().subTitleTextColor
        ),)
      ],
    )
    );
  }
}