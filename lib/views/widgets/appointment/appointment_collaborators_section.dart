import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../models/employee.dart';

class AppointmentCollaboratorsSection extends StatelessWidget {
  final List<Employee> employees;

  const AppointmentCollaboratorsSection({
    super.key,
    required this.employees,
  });

  Widget _buildCollaboratorFallback(AppColors colors) {
    return Container(
      color: colors.surfaceElevated,
      child: Icon(
        Icons.person,
        size: 38,
        color: colors.primary,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Flexible(
              child: Text(
                'Colaboradores:',
                style: TextStyle(
                  color: colors.textPrimary,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.people_outline,
                  size: 15,
                  color: colors.textMuted,
                ),
                const SizedBox(width: 4),
                Text(
                  '${employees.length} ${employees.length == 1 ? "Colaborador" : "Colaboradores"}',
                  style: TextStyle(
                    color: colors.textMuted,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 14),
        if (employees.isEmpty) ...[
          Text(
            'Nenhum colaborador atribuído.',
            style: TextStyle(color: colors.textMuted),
          ),
        ] else ...[
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            child: Row(
              children: employees.map((emp) {
                return Container(
                  margin: const EdgeInsets.only(right: 18),
                  child: Column(
                    children: [
                      Container(
                        width: 72,
                        height: 72,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: colors.borderSubtle,
                            width: 2,
                          ),
                        ),
                        child: ClipOval(
                          child: emp.fullAvatarUrl != null &&
                                  emp.fullAvatarUrl!.isNotEmpty
                              ? Image.network(
                                  emp.fullAvatarUrl!,
                                  fit: BoxFit.cover,
                                  errorBuilder:
                                      (context, error, stackTrace) =>
                                          _buildCollaboratorFallback(colors),
                                )
                              : _buildCollaboratorFallback(colors),
                        ),
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        width: 78,
                        child: Text(
                          emp.name,
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: colors.textPrimary,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ],
    );
  }
}
