import 'package:flutter/material.dart';
import 'package:front_end/views/widgets/shared/team_avatar_stack.dart';
import '../../../core/theme/app_colors.dart';
import '../../../models/appointment.dart';
import '../../pages/appointment_details_page.dart';

class ScheduleCard extends StatelessWidget {
  final Appointment appointment;
  final VoidCallback? onReturn;

  const ScheduleCard({
    super.key,
    required this.appointment,
    this.onReturn,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () async {
        final changed = await Navigator.push<bool>(
          context,
          MaterialPageRoute(
            builder: (context) =>
                AppointmentDetailsPage(appointment: appointment),
          ),
        );
        if (changed == true && onReturn != null) {
          onReturn!();
        }
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: colors.card,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: colors.cardBorder),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    appointment.service.first.name,
                    style: TextStyle(
                      color: colors.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Text(
                  appointment.formattedTime,
                  style: TextStyle(
                    color: colors.textMuted,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                Icon(
                  Icons.person_outline,
                  size: 16,
                  color: colors.textMuted,
                ),
                const SizedBox(width: 8),
                Text(
                  appointment.client,
                  style: TextStyle(color: colors.textSecondary, fontSize: 13),
                ),
              ],
            ),

            const SizedBox(height: 8),

            Row(
              children: [
                Icon(
                  Icons.directions_car_outlined,
                  size: 16,
                  color: colors.textMuted,
                ),
                const SizedBox(width: 8),
                Text(
                  appointment.car,
                  style: TextStyle(color: colors.textSecondary, fontSize: 13),
                ),
              ],
            ),
            const SizedBox(height: 14),

            TeamAvatarStack(employees: appointment.employee),
          ],
        ),
      ),
    );
  }
}
