import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class AppointmentDatePickerHelper {
  static ThemeData _themeFor(BuildContext context) {
    final base = Theme.of(context);
    final colors = context.appColors;
    return base.copyWith(
      colorScheme: base.colorScheme.copyWith(
        primary: colors.primary,
        onPrimary: Colors.white,
        surface: colors.surfaceElevated,
        onSurface: colors.textPrimary,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: colors.surfaceElevated,
      ),
    );
  }

  static Future<DateTime?> pickDateTime({
    required BuildContext context,
    required DateTime initialDate,
    DateTime? firstDate,
    DateTime? lastDate,
    required String dateHelpText,
    required String timeHelpText,
  }) async {
    final effectiveFirstDate = firstDate ?? DateTime(2020);
    final effectiveLastDate = lastDate ?? DateTime(2035);

    final safeInitialDate = initialDate.isBefore(effectiveFirstDate)
        ? effectiveFirstDate
        : (initialDate.isAfter(effectiveLastDate)
            ? effectiveLastDate
            : initialDate);

    final pickedDate = await showDatePicker(
      context: context,
      initialDate: safeInitialDate,
      firstDate: effectiveFirstDate,
      lastDate: effectiveLastDate,
      helpText: dateHelpText,
      builder: (context, child) => Theme(
        data: _themeFor(context),
        child: child!,
      ),
    );

    if (pickedDate == null || !context.mounted) return null;

    final pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(initialDate),
      helpText: timeHelpText,
      builder: (context, child) => Theme(
        data: _themeFor(context),
        child: child!,
      ),
    );

    if (pickedTime == null) return null;

    return DateTime(
      pickedDate.year,
      pickedDate.month,
      pickedDate.day,
      pickedTime.hour,
      pickedTime.minute,
    );
  }

  static Future<({DateTime start, DateTime end})?> promptReschedule({
    required BuildContext context,
    required DateTime currentStartDate,
    DateTime? currentEndDate,
  }) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    final newStart = await pickDateTime(
      context: context,
      initialDate: currentStartDate.isBefore(now) ? now : currentStartDate,
      firstDate: today,
      dateHelpText: 'SELECIONE A NOVA DATA DE INÍCIO',
      timeHelpText: 'SELECIONE O NOVO HORÁRIO DE INÍCIO',
    );

    if (newStart == null || !context.mounted) return null;

    if (newStart.isBefore(DateTime.now())) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Color(0xFFDC2626),
          content: Text(
            'Não é possível reagendar para uma data ou horário no passado.',
          ),
          duration: Duration(seconds: 3),
        ),
      );
      return null;
    }

    final currentDuration = currentEndDate != null &&
            currentEndDate.isAfter(currentStartDate)
        ? currentEndDate.difference(currentStartDate)
        : const Duration(hours: 1);
    final defaultEndDate = newStart.add(currentDuration);

    final newEnd = await pickDateTime(
      context: context,
      initialDate: defaultEndDate,
      firstDate: DateTime(newStart.year, newStart.month, newStart.day),
      dateHelpText: 'SELECIONE A NOVA DATA PREVISTA DE TÉRMINO',
      timeHelpText: 'SELECIONE O NOVO HORÁRIO PREVISTO DE TÉRMINO',
    );

    if (newEnd == null) return null;

    if (!newEnd.isAfter(newStart)) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            backgroundColor: Color(0xFFDC2626),
            content:
                Text('A data prevista de término deve ser posterior ao início.'),
            duration: Duration(seconds: 3),
          ),
        );
      }
      return null;
    }

    return (start: newStart, end: newEnd);
  }

  static Future<DateTime?> promptEndDate({
    required BuildContext context,
    required DateTime currentStartDate,
    DateTime? currentEndDate,
  }) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final startDay = DateTime(
      currentStartDate.year,
      currentStartDate.month,
      currentStartDate.day,
    );
    final minDay = startDay.isAfter(today) ? startDay : today;
    final initialDate = currentEndDate ?? currentStartDate;

    final newEnd = await pickDateTime(
      context: context,
      initialDate: initialDate.isBefore(now) ? now : initialDate,
      firstDate: minDay,
      dateHelpText: 'SELECIONE A NOVA DATA PREVISTA DE TÉRMINO',
      timeHelpText: 'SELECIONE O NOVO HORÁRIO PREVISTO DE TÉRMINO',
    );

    if (newEnd == null) return null;

    if (newEnd.isBefore(DateTime.now())) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            backgroundColor: Color(0xFFDC2626),
            content: Text('A data prevista de término não pode estar no passado.'),
            duration: Duration(seconds: 3),
          ),
        );
      }
      return null;
    }

    if (!newEnd.isAfter(currentStartDate)) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            backgroundColor: Color(0xFFDC2626),
            content:
                Text('A data prevista de término deve ser posterior ao início.'),
            duration: Duration(seconds: 3),
          ),
        );
      }
      return null;
    }

    return newEnd;
  }
}
