part of 'generic_widgets.dart';

class CustomScreenTemplateWidget extends StatelessWidget {
  final String title;
  final Widget child;
  final String? buttonText;
  final VoidCallback? onTap;
  final VoidCallback? onBack; // <-- Add this
  final bool showBottomButton;
  final bool showBackButton;
  final Widget? bottomWidget;

  const CustomScreenTemplateWidget({
    super.key,
    required this.title,
    required this.child,
    this.buttonText,
    this.onTap,
    this.onBack,
    this.bottomWidget,
    this.showBottomButton = false,
    this.showBackButton = true,
  });

  @override
  Widget build(BuildContext context) {
    return PopScope( // <-- Capture physical back press
      onPopInvokedWithResult:(context, didPop){
         if (onBack != null) {
          onBack!();
           // prevent default pop
        }
         
      },
      child: Scaffold(
        bottomSheet: showBottomButton
            ? Padding(
                padding: EdgeInsets.fromLTRB(
                  AppTheme.horizontalPadding,
                  AppTheme.horizontalPadding,
                  AppTheme.horizontalPadding,
                  AppTheme.bottomPadding,
                ),
                child: bottomWidget ??
                    CustomElevatedButton(
                      title: buttonText ?? "Next",
                      onTap: onTap,
                    ),
              )
            : null,
        appBar: AppBar(
          elevation: 0.0,
          automaticallyImplyLeading: false, // disable default back button
          backgroundColor: AppColorTheme().primary,
          centerTitle: true,
          title: Text(
            title,
            style: AppTextTheme().subHeadingText.copyWith(
              color: AppColorTheme().white,
            ),
          ),
          leading: showBackButton
              ? IconButton(
                  icon: const Icon(Icons.arrow_back),
                  color: AppColorTheme().white,
                  onPressed: () {
                    if (onBack != null) {
                      onBack!();
                    } else {
                      Navigator.pop(context);
                    }
                  },
                )
              : null,
        ),
        body: child,
      ),
    );
  }
}
