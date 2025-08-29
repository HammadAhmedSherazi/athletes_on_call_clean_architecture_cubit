part of 'form_widgets.dart';

class LabelDropDownWidget<T> extends StatelessWidget {
  final String label;
  final String hintText;
  final List<CustomDropDownOption<T>> options;
  final T? value;
  final ValueChanged<T?>? onChanged;
  final String? Function(String?)? validator;
  final Widget? suffixIcon;

  const LabelDropDownWidget({
    super.key,
    required this.label,
    required this.hintText,
    required this.options,
    this.onChanged,
    this.value,
    this.validator,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextTheme().bodyText.copyWith(
            color: AppColorTheme().black.withValues(alpha: 0.6),
          ),
        ),
        7.h, // Ensure .h extension is defined, or use SizedBox
        CustomDropDown(
          options: options,

          value: value,
          placeholderText: hintText,
          expandIcon: suffixIcon,
          onChanged: onChanged,
        ),
        14.h,
      ],
    );
  }
}
