part of 'form_widgets.dart';

class LabelDatePicker extends StatefulWidget {
  final String label;
  final String hintText;
  final DateTime? initialDate;
  final DateTime? firstDate;
  final DateTime? lastDate;
  final DateTime? selectedDate;
  final ValueChanged<DateTime?> onDateSelected;
  final Widget? suffixIcon;

  const LabelDatePicker({
    super.key,
    required this.label,
    required this.hintText,
    required this.onDateSelected,
    this.initialDate,
    this.firstDate,
    this.lastDate,
    this.selectedDate,
    this.suffixIcon,
  });

  @override
  State<LabelDatePicker> createState() => _LabelDatePickerState();
}

class _LabelDatePickerState extends State<LabelDatePicker> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(
      text: Helpers.formatDate(widget.selectedDate),
    );
  }

  @override
  void didUpdateWidget(covariant LabelDatePicker oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedDate != widget.selectedDate) {
      _controller.text = Helpers.formatDate(widget.selectedDate);
    }
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: widget.initialDate ?? DateTime(now.year - 13),
      firstDate: widget.firstDate ?? DateTime(now.year - 100),
      lastDate: widget.lastDate ?? now,
    );
    if (picked != null) {
      widget.onDateSelected(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return LabeledTextField(
          label: widget.label,
          hintText: widget.hintText,
          controller: _controller,
          readOnly: true,
          suffixIcon: widget.suffixIcon ??
              Icon(
                Icons.calendar_month_outlined,
                color: AppColorTheme().grey,
              ),
          onTap: _pickDate,
        );
  }
}
