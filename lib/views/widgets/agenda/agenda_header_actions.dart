import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../viewmodels/appointment_viewmodel.dart';

class AgendaHeaderActions extends StatelessWidget {
  final AgendaFilter currentFilter;
  final ValueChanged<AgendaFilter> onFilterChanged;
  final bool hasNotifications;
  final VoidCallback onNotificationsTap;

  const AgendaHeaderActions({
    super.key,
    required this.currentFilter,
    required this.onFilterChanged,
    required this.hasNotifications,
    required this.onNotificationsTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          'Agendamentos',
          style: TextStyle(
            color: colors.textPrimary,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            PopupMenuButton<AgendaFilter>(
              initialValue: currentFilter,
              color: colors.surfaceElevated,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(color: colors.divider),
              ),
              onSelected: onFilterChanged,
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: AgendaFilter.forMe,
                  child: Text(
                    'Para mim',
                    style: TextStyle(
                      color: currentFilter == AgendaFilter.forMe
                          ? colors.primary
                          : colors.textPrimary,
                      fontWeight: currentFilter == AgendaFilter.forMe
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),
                ),
                PopupMenuItem(
                  value: AgendaFilter.all,
                  child: Text(
                    'Todos',
                    style: TextStyle(
                      color: currentFilter == AgendaFilter.all
                          ? colors.primary
                          : colors.textPrimary,
                      fontWeight: currentFilter == AgendaFilter.all
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),
                ),
              ],
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: colors.card,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: colors.cardBorder),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      currentFilter == AgendaFilter.forMe
                          ? 'Para mim'
                          : 'Todos',
                      style: TextStyle(
                        color: colors.textPrimary,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Icon(
                      Icons.keyboard_arrow_down,
                      color: colors.textSecondary,
                      size: 18,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 10),
            GestureDetector(
              onTap: onNotificationsTap,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: colors.card,
                      shape: BoxShape.circle,
                      border: Border.all(color: colors.cardBorder),
                    ),
                    child: Icon(
                      Icons.notifications_none_rounded,
                      color: colors.textPrimary,
                      size: 20,
                    ),
                  ),
                  if (hasNotifications)
                    Positioned(
                      top: 1,
                      right: 1,
                      child: Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: colors.primary,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: colors.card,
                            width: 1.5,
                          ),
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
