part of 'form_widgets.dart';

class LabeledTextField extends StatelessWidget {
  final String? label;
  final String hintText;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final bool obscureText;
  final TextInputType keyboardType;
  final Widget? suffixIcon;
  final bool readOnly;
  final VoidCallback? onTap;
  final Widget? labelWidget;
  final int? maxline;
  final int ? minline;

  const LabeledTextField({
    super.key,
    this.label,
    required this.hintText,
    this.controller,
    this.validator,
    this.obscureText = false,
    this.readOnly = false,
    this.suffixIcon,
    this.onTap,
    this.labelWidget,
    this.keyboardType = TextInputType.text,
    this.maxline,
    this.minline
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
     labelWidget ??   Text(
          label ?? "",
          style: AppTextTheme().bodyText.copyWith(
            color: AppColorTheme().black.withValues(alpha: 0.6),
          ),
        ),
        7.h,
        CustomTextField(
          controller: controller,
          validator: validator,
          suffixIcon: suffixIcon,
          hintText: hintText,
          readOnly: readOnly,
          onTap: onTap,
          obscureText: obscureText,
          keyboardType: keyboardType,
          maxLines: maxline ?? 1,
          minLines: minline ?? 1,
        ),
        14.h,
      ],
    );
  }
}
