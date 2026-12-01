import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class DaySelectorItem extends StatelessWidget {
  final int dayNumber;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const DaySelectorItem({
    super.key,
    required this.dayNumber,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final isDark = context.isDarkTheme;

    final unselectedBg = isDark ? colors.card : colors.cardMuted;
    final unselectedCircleBg = isDark ? colors.cardMuted : colors.surface;
    final selectedLabelColor = isDark ? Colors.black : Colors.white;
    final selectedCircleBg = isDark ? Colors.black : Colors.white;
    final selectedNumberColor = isDark ? Colors.white : colors.primary;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 46,
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? colors.primary : unselectedBg,
          borderRadius: BorderRadius.circular(26),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              label,
              style: TextStyle(
                color: isSelected ? selectedLabelColor : colors.textSecondary,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              width: 34,
              height: 34,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isSelected ? selectedCircleBg : unselectedCircleBg,
                shape: BoxShape.circle,
              ),
              child: Text(
                '$dayNumber',
                style: TextStyle(
                  color: isSelected ? selectedNumberColor : colors.textPrimary,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
