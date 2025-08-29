part of 'views.dart';

class PrivacyPolicyView extends StatefulWidget {
  const PrivacyPolicyView({super.key});

  @override
  State<PrivacyPolicyView> createState() => _PrivacyPolicyViewState();
}

class _PrivacyPolicyViewState extends State<PrivacyPolicyView> {
  @override
  Widget build(BuildContext context) {
    return CustomScreenTemplateWidget(title: "Privacy Policy", child: 
    ListView(
      padding: AppTheme().pagePadding,
      children: [
        Text("Privacy Policy (Sample – Placeholder Only) Information Collection We collect basic information such as name, email, account role, and any data voluntarily submitted (e.g., profile images, certifications). Purpose of Collection This data is used to operate the platform: match users to opportunities, manage sessions, and provide communication and scheduling services. Data Sharing We do not share your personal information with unauthorized third parties. Some data may be processed by verified partners (e.g., payment processors or notification services). Data Access & Controls Users can view or request edits to their personal data. Sensitive data may be hidden or restricted based on role. Security We implement technical safeguards to protect your data from unauthorized access. No system is completely secure, but we actively monitor and protect the environment. Questions If you have concerns about privacy or data usage, you may contact our team at support@example.com.", style: AppTextTheme().bodyText.copyWith(
          color: AppColorTheme().subTitleTextColor
        ),)
      ],
    )
    );
  }
}