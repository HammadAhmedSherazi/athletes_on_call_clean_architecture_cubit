part of 'generic_widgets.dart';

class CustomModalWidget extends StatelessWidget {
  final String title;
  final List<Widget> children;
  final String buttonText;
  final VoidCallback onTap;
  final bool isEnable;
  const CustomModalWidget({super.key, required this.title, required this.children,required this.buttonText, required this.onTap, this.isEnable = true});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 50,
        // top: 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
       
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(title, style: AppTextTheme().subHeadingText.copyWith(
                fontSize: 24,
                color: AppColorTheme().primary
              )),
            ],
          ),
         10.h,
          ...children,
         20.h,
         CustomElevatedButton(
          title: buttonText,
          buttonColor: !isEnable? AppColorTheme().secondary.withValues(alpha: 0.6) : AppColorTheme().secondary ,
          onTap: isEnable? onTap:null,
         ),
         
              ],
      ),
    );
  
  }
}