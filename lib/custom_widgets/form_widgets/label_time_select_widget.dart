part of 'form_widgets.dart';

class LabelTimePicker extends StatefulWidget {
  final String label;
  final String hintText;
  final TimeOfDay? initialTime;
  final TimeOfDay? selectedTime;
  final ValueChanged<TimeOfDay?> onTimeSelected;
  final Widget? suffixIcon;

  const LabelTimePicker({
    super.key,
    required this.label,
    required this.hintText,
    required this.onTimeSelected,
    this.initialTime,
    this.selectedTime,
    this.suffixIcon,
  });

  @override
  State<LabelTimePicker> createState() => _LabelTimePickerState();
}

class _LabelTimePickerState extends State<LabelTimePicker> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(
      text: _formatTime(widget.selectedTime),
    );
  }

  @override
  void didUpdateWidget(covariant LabelTimePicker oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedTime != widget.selectedTime) {
      _controller.text = _formatTime(widget.selectedTime);
    }
  }

  String _formatTime(TimeOfDay? time) {
    if (time == null) return '';
    final now = DateTime.now();
    final dt = DateTime(now.year, now.month, now.day, time.hour, time.minute);
    final localTime = TimeOfDay.fromDateTime(dt);
    final hour = localTime.hourOfPeriod == 0 ? 12 : localTime.hourOfPeriod;
    final minute = localTime.minute.toString().padLeft(2, '0');
    final period = localTime.period == DayPeriod.am ? "AM" : "PM";
    return "$hour : $minute $period";
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: widget.initialTime ?? TimeOfDay.now(),
    );
    if (picked != null) {
      widget.onTimeSelected(picked);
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
            Icons.access_time_outlined,
            color: Colors.grey,
          ),
      onTap: _pickTime,
    );
  }
}
