part of 'form_widgets.dart';

class LabelTextMultipleSelectWidget<T> extends StatelessWidget {
  final String label;
  final String hintText;
  final List<T> selectedItems;
  final List<T> options;
  final String Function(T) itemLabel;
  final ValueChanged<List<T>> onChanged;
  final Widget? suffixIcon;

  const LabelTextMultipleSelectWidget({
    super.key,
    required this.label,
    required this.hintText,
    required this.selectedItems,
    required this.options,
    required this.itemLabel,
    required this.onChanged,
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
        7.h,
        ChipTextField<T>(
          selectedItems: selectedItems,
          allOptions: options,
          itemLabel: itemLabel,
          onChanged: onChanged,
          hintText: hintText,
        ),
        14.h,
      ],
    );
  }
}
