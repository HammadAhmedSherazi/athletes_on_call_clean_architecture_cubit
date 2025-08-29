part of 'form_widgets.dart';

class ChipTextField<T> extends StatelessWidget {
  final List<T> selectedItems;
  final List<T> allOptions;
  final String Function(T) itemLabel;
  final void Function(List<T>) onChanged;
  final String hintText;

  const ChipTextField({
    super.key,
    required this.selectedItems,
    required this.allOptions,
    required this.itemLabel,
    required this.onChanged,
    this.hintText = 'Select options',
  });

 void _showSelectionDialog(BuildContext context) async {
  List<T> tempSelected = [...selectedItems];

  await showDialog(
    context: context,
    builder: (_) => AlertDialog(
      title: Text(hintText),
      content: StatefulBuilder(
        builder: (context, setState) {
          return SingleChildScrollView(
            child: Column(
              children: allOptions.map((item) {
                final isSelected = tempSelected.contains(item);
                return CheckboxListTile(
                  title: Text(itemLabel(item)),
                  value: isSelected,
                  onChanged: (checked) {
                    setState(() {
                      if (checked == true) {
                        tempSelected.add(item);
                      } else {
                        tempSelected.remove(item);
                      }
                    });
                  },
                );
              }).toList(),
            ),
          );
        },
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            onChanged(tempSelected);
            Navigator.pop(context);
          },
          child: const Text('Done'),
        ),
      ],
    ),
  );
}  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _showSelectionDialog(context),
      child: Container(
        padding:  EdgeInsets.symmetric(horizontal: 12, vertical: selectedItems.isNotEmpty? 8: 10),
        decoration: BoxDecoration(
          
          border: Border.all(color: AppColorTheme().black.withValues(alpha: 0.1)),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Expanded(
              child: selectedItems.isNotEmpty? Wrap(
                spacing: 6,
                runSpacing: 6,
                children: selectedItems.map((item) {
                  return Chip(
                    label: Text(itemLabel(item)),
                 
                    backgroundColor: Colors.grey[300],
                    deleteIcon: Icon(Icons.close, size: 16),
                    onDeleted: () {
  final updated = [...selectedItems]..remove(item);
  onChanged(updated);
},
                  );
                }).toList(),
              ): Text(hintText, style: AppTextTheme().bodyText.copyWith(
              color: AppColorTheme().black.withValues(alpha: 0.4),
            ),),
            ),
           Icon(Icons.arrow_drop_down, color: AppColorTheme().grey),
          ],
        ) ,
      ),
    );
  }
}
