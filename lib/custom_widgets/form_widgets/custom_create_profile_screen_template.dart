part of 'form_widgets.dart';

class CustomCreateProfileScreenTemplate extends StatefulWidget {
  final List<ProfileStepDataModel> steps;
  final String? buttonText;
  final VoidCallback? onTap;
  const CustomCreateProfileScreenTemplate({
    super.key,
    this.buttonText,
    required this.steps,
    this.onTap,
  });

  @override
  State<CustomCreateProfileScreenTemplate> createState() =>
      _CustomCreateProfileScreenTemplateState();
}

class _CustomCreateProfileScreenTemplateState extends State<CustomCreateProfileScreenTemplate> {
  VoidCallback _goToNextStep = () {};
  VoidCallback _goToPreviousStep = () {};

  @override
  Widget build(BuildContext context) {
    return CustomScreenTemplateWidget(
      title: "Create Profile",
      showBackButton: true,
      showBottomButton: true,
      buttonText: "Continue",
      onTap: _goToNextStep, // Always safe now
      child: CustomHorizontalStepper(
        steps: widget.steps,
        onReady: ({
          required VoidCallback nextStep,
          required VoidCallback previousStep,
        }) {
          _goToNextStep = nextStep;
          _goToPreviousStep = previousStep;
        },
      ),
    );
  }
}

