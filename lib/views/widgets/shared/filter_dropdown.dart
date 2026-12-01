import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class FilterDropdownOption<T> {
  final T value;
  final String label;

  const FilterDropdownOption({
    required this.value,
    required this.label,
  });
}

class FilterDropdown<T> extends StatelessWidget {
  final String prefixText;
  final T selectedValue;
  final List<FilterDropdownOption<T>> options;
  final ValueChanged<T> onSelected;

  const FilterDropdown({
    super.key,
    this.prefixText = 'Filtrar por',
    required this.selectedValue,
    required this.options,
    required this.onSelected,
  });

  String get _currentLabel {
    final match = options.where((o) => o.value == selectedValue);
    if (match.isNotEmpty) return match.first.label;
    return options.isNotEmpty ? options.first.label : '';
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Row(
      children: [
        Text(
          prefixText,
          style: TextStyle(
            color: colors.textSecondary,
            fontSize: 13,
          ),
        ),
        const SizedBox(width: 8),
        PopupMenuButton<T>(
          initialValue: selectedValue,
          onSelected: onSelected,
          color: colors.card,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(color: colors.cardBorder),
          ),
          itemBuilder: (context) {
            return options.map((opt) {
              final isCurrent = selectedValue == opt.value;
              return PopupMenuItem<T>(
                value: opt.value,
                child: Text(
                  opt.label,
                  style: TextStyle(
                    color: isCurrent ? colors.primary : colors.textPrimary,
                    fontWeight: isCurrent ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              );
            }).toList();
          },
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 6,
            ),
            decoration: BoxDecoration(
              color: colors.filterFill,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: colors.border,
                width: 1,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  _currentLabel,
                  style: TextStyle(
                    color: colors.textPrimary,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(width: 4),
                Icon(
                  Icons.keyboard_arrow_down,
                  color: colors.textSecondary,
                  size: 16,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
