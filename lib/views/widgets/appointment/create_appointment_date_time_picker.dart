import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class CreateAppointmentDateTimePicker extends StatelessWidget {
  final DateTime selectedDate;
  final TimeOfDay selectedStartTime;
  final TimeOfDay selectedEndTime;
  final ValueChanged<DateTime> onDateChanged;
  final ValueChanged<TimeOfDay> onStartTimeChanged;
  final ValueChanged<TimeOfDay> onEndTimeChanged;

  const CreateAppointmentDateTimePicker({
    super.key,
    required this.selectedDate,
    required this.selectedStartTime,
    required this.selectedEndTime,
    required this.onDateChanged,
    required this.onStartTimeChanged,
    required this.onEndTimeChanged,
  });

  ThemeData _pickerThemeFor(BuildContext context) {
    final base = Theme.of(context);
    final colors = context.appColors;
    return base.copyWith(
      colorScheme: base.colorScheme.copyWith(
        primary: colors.primary,
        onPrimary: Colors.white,
        surface: colors.surfaceElevated,
        onSurface: colors.textPrimary,
      ),
    );
  }

  Future<void> _pickDate(BuildContext context) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final safeInitialDate = selectedDate.isBefore(today) ? today : selectedDate;

    final picked = await showDatePicker(
      context: context,
      initialDate: safeInitialDate,
      firstDate: today,
      lastDate: DateTime.now().add(const Duration(days: 365 * 5)),
      builder: (context, child) => Theme(
        data: _pickerThemeFor(context),
        child: child!,
      ),
    );
    if (picked != null) {
      onDateChanged(picked);
    }
  }

  Future<void> _pickStartTime(BuildContext context) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: selectedStartTime,
      builder: (context, child) => Theme(
        data: _pickerThemeFor(context),
        child: child!,
      ),
    );
    if (picked != null) {
      onStartTimeChanged(picked);
    }
  }

  Future<void> _pickEndTime(BuildContext context) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: selectedEndTime,
      builder: (context, child) => Theme(
        data: _pickerThemeFor(context),
        child: child!,
      ),
    );
    if (picked != null) {
      onEndTimeChanged(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final dayStr = selectedDate.day.toString().padLeft(2, '0');
    final monthStr = selectedDate.month.toString().padLeft(2, '0');
    final yearStr = selectedDate.year.toString();

    final startHourStr = selectedStartTime.hour.toString().padLeft(2, '0');
    final startMinStr = selectedStartTime.minute.toString().padLeft(2, '0');

    final endHourStr = selectedEndTime.hour.toString().padLeft(2, '0');
    final endMinStr = selectedEndTime.minute.toString().padLeft(2, '0');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Data do Agendamento',
          style: TextStyle(
            color: colors.textPrimary,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 10),
        GestureDetector(
          onTap: () => _pickDate(context),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: colors.inputFill,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: colors.border),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.calendar_today_outlined,
                  color: colors.primary,
                  size: 18,
                ),
                const SizedBox(width: 12),
                Text(
                  '$dayStr/$monthStr/$yearStr',
                  style: TextStyle(color: colors.textPrimary, fontSize: 14),
                ),
                const Spacer(),
                Icon(
                  Icons.edit_calendar_outlined,
                  color: colors.iconMuted,
                  size: 18,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 18),
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Início',
                    style: TextStyle(
                      color: colors.textPrimary,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 10),
                  GestureDetector(
                    onTap: () => _pickStartTime(context),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        color: colors.inputFill,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: colors.border),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.access_time,
                            color: colors.primary,
                            size: 18,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '$startHourStr:$startMinStr',
                            style: TextStyle(
                              color: colors.textPrimary,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Término',
                    style: TextStyle(
                      color: colors.textPrimary,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 10),
                  GestureDetector(
                    onTap: () => _pickEndTime(context),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        color: colors.inputFill,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: colors.border),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.access_time_filled,
                            color: colors.textMuted,
                            size: 18,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '$endHourStr:$endMinStr',
                            style: TextStyle(
                              color: colors.textPrimary,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
