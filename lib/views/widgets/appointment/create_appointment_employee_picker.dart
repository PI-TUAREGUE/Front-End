import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../models/employee.dart';
import '../../../viewmodels/employee_viewmodel.dart';

class CreateAppointmentEmployeePicker extends StatelessWidget {
  final EmployeeViewModel employeeViewModel;
  final String? currentUserId;
  final List<String> selectedInvitedEmployeeIds;
  final ValueChanged<String> onEmployeeToggled;

  const CreateAppointmentEmployeePicker({
    super.key,
    required this.employeeViewModel,
    required this.currentUserId,
    required this.selectedInvitedEmployeeIds,
    required this.onEmployeeToggled,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final isDark = context.isDarkTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Convidar outros mecânicos',
          style: TextStyle(
            color: colors.textPrimary,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 10),
        ListenableBuilder(
          listenable: employeeViewModel,
          builder: (context, _) {
            if (employeeViewModel.isLoading) {
              return Center(
                child: CircularProgressIndicator(color: colors.primary),
              );
            }

            final employees = employeeViewModel.employees
                .where((e) =>
                    e.id != currentUserId &&
                    e.status == EmployeeStatus.active)
                .toList();

            if (employees.isEmpty) {
              return Text(
                'Nenhum outro mecânico ativo disponível para convidar.',
                style: TextStyle(color: colors.textMuted, fontSize: 13),
              );
            }

            return Wrap(
              spacing: 8,
              runSpacing: 8,
              children: employees.map((e) {
                final isSelected = selectedInvitedEmployeeIds.contains(e.id);
                return FilterChip(
                  selected: isSelected,
                  label: Text(e.name),
                  selectedColor: colors.primary,
                  backgroundColor: isDark ? colors.card : colors.cardMuted,
                  labelStyle: TextStyle(
                    color: isSelected
                        ? (isDark ? Colors.black : Colors.white)
                        : colors.textPrimary,
                    fontWeight:
                        isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                  side: BorderSide.none,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  onSelected: (_) => onEmployeeToggled(e.id),
                );
              }).toList(),
            );
          },
        ),
      ],
    );
  }
}
