part of 'form_widgets.dart';

class CustomHorizontalStepper extends StatefulWidget {
  final List<ProfileStepDataModel> steps;

  final void Function({
    required VoidCallback nextStep,
    required VoidCallback previousStep,
  })? onReady;

  const CustomHorizontalStepper({
    super.key,
    required this.steps,
    this.onReady,
  });

  @override
  State<CustomHorizontalStepper> createState() => _CustomHorizontalStepperState();
}

class _CustomHorizontalStepperState extends State<CustomHorizontalStepper> {
  int selectedStep = 0;

  @override
  void initState() {
    super.initState();

    // Expose both step functions to parent
    widget.onReady?.call(
      nextStep: nextStep,
      previousStep: previousStep,
    );
  }

  void nextStep() {
    if (selectedStep < widget.steps.length - 1) {
      setState(() {
        selectedStep++;
      });
    }
  }

  void previousStep() {
    if (selectedStep > 0) {
      setState(() {
        selectedStep--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final black = Colors.black;
    final grey = Colors.grey;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppTheme.horizontalPadding,
        AppTheme.horizontalPadding,
        AppTheme.horizontalPadding,
        AppTheme.bottomPadding * 3,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Horizontal Stepper
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(widget.steps.length, (index) {
              final isActive = index == selectedStep;
              final isDone = index < selectedStep;

              return index < widget.steps.length - 1
                  ? Expanded(
                      child: Row(
                      
                        children: [
                      
                          _buildStepCircle(index, isActive, isDone),
                          Expanded(
                            child: Container(
                              height: 1,
                              color: grey,
                              margin: EdgeInsets.only(left: 4),
                            ),
                          ),
                        ],
                      ),
                    )
                  : _buildStepCircle(index, isActive, isDone);
            }),
          ),
          14.h,
          Text(
            widget.steps[selectedStep].title,
            style: AppTextTheme().bodyText.copyWith(fontSize: 16),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 15),
            child: Divider(color: Color.fromRGBO(10, 38, 73, 0.4)),
          ),
          Expanded(child: widget.steps[selectedStep].child),
        ],
      ),
    );
  }

  Widget _buildStepCircle(int index, bool isActive, bool isDone,) {
    final black = Colors.black;
    final grey = Colors.grey;
    return Container(
      width: 32,
      height: 32,
      margin: index != 0? EdgeInsets.only(left: 5) : null,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isDone ? black : Colors.transparent,
        border: Border.all(color: isActive ? black : grey, width: 1.5),
      ),
      alignment: Alignment.center,
      child: Text(
        '${index + 1}',
        style: TextStyle(
          color: isDone ? Colors.white : isActive ? AppColorTheme().primary : grey,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class ProfileStepDataModel {
  final String title;
  final Widget child;

  ProfileStepDataModel({required this.title, required this.child});
}
