import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../models/appointment.dart';

class AppointmentInfoCard extends StatelessWidget {
  final Appointment appointment;
  final bool canEditStatus;
  final VoidCallback? onStatusTap;
  final bool canEditDates;
  final VoidCallback? onStartDateTap;
  final VoidCallback? onEndDateTap;

  const AppointmentInfoCard({
    super.key,
    required this.appointment,
    this.canEditStatus = false,
    this.onStatusTap,
    this.canEditDates = false,
    this.onStartDateTap,
    this.onEndDateTap,
  });

  String _formatHour(DateTime date) {
    return '${date.hour.toString().padLeft(2, '0')}h';
  }

  String _formatDayMonth(DateTime date) {
    const months = [
      'Jan.',
      'Fev.',
      'Mar.',
      'Abr.',
      'Mai.',
      'Jun.',
      'Jul.',
      'Ago.',
      'Set.',
      'Out.',
      'Nov.',
      'Dez.'
    ];
    final day = date.day.toString().padLeft(2, '0');
    final month = months[date.month - 1];
    return '$day de $month';
  }

  String _formatYear(DateTime date) {
    return '${date.year}';
  }

  Widget _buildUnderlinedDateItem(String text, AppColors colors) {
    return Container(
      padding: const EdgeInsets.only(bottom: 2),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: colors.primary,
            width: 1.5,
          ),
        ),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: colors.textPrimary,
          fontSize: 13,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildDateRow(
    DateTime date,
    AppColors colors, {
    VoidCallback? onTap,
    bool isEditable = false,
  }) {
    final row = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildUnderlinedDateItem(_formatHour(date), colors),
        const SizedBox(width: 8),
        _buildUnderlinedDateItem(_formatDayMonth(date), colors),
        const SizedBox(width: 8),
        _buildUnderlinedDateItem(_formatYear(date), colors),
        if (isEditable) ...[
          const SizedBox(width: 6),
          Icon(
            Icons.edit_calendar_outlined,
            color: colors.primary,
            size: 15,
          ),
        ],
      ],
    );

    if (isEditable && onTap != null) {
      return InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(6),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 2),
          child: row,
        ),
      );
    }
    return row;
  }

  Color _getStatusColor(SchedulingStatus status) {
    switch (status) {
      case SchedulingStatus.finished:
        return const Color(0xFF2EBD59);
      case SchedulingStatus.wik:
        return const Color(0xFF0284C7);
      case SchedulingStatus.scheduled:
        return const Color(0xFFFF7A00);
      case SchedulingStatus.late:
      case SchedulingStatus.canceled:
        return const Color(0xFFDC2626);
    }
  }

  String _getStatusLabel(SchedulingStatus status) {
    if (status == SchedulingStatus.finished) return 'Finalizado';
    return status.label;
  }

  Widget _buildInfoRow({
    required String label,
    required String value,
    required AppColors colors,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            color: colors.textLabel,
            fontSize: 14,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: TextStyle(
              color: colors.textPrimary,
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final statusColor = _getStatusColor(appointment.status);
    final statusLabel = _getStatusLabel(appointment.status);
    final createdDate = appointment.startDate;
    final finishedDate = appointment.endDate ?? appointment.startDate;
    final scheduledBy = appointment.employee.isNotEmpty
        ? appointment.employee.first.name
        : 'Não informado';

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 14,
      ),
      decoration: BoxDecoration(
        color: colors.surfaceElevated,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.cardBorder),
      ),
      child: Column(
        children: [
          _buildInfoRow(
            label: 'Nome',
            value: appointment.client,
            colors: colors,
          ),
          Divider(
            color: colors.divider,
            height: 26,
            thickness: 1,
          ),
          _buildInfoRow(
            label: 'Carro',
            value: appointment.car,
            colors: colors,
          ),
          Divider(
            color: colors.divider,
            height: 26,
            thickness: 1,
          ),
          _buildInfoRow(
            label: 'Placa',
            value: appointment.plate,
            colors: colors,
          ),
          Divider(
            color: colors.divider,
            height: 26,
            thickness: 1,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Início',
                style: TextStyle(
                  color: colors.textLabel,
                  fontSize: 14,
                ),
              ),
              _buildDateRow(
                createdDate,
                colors,
                onTap: onStartDateTap,
                isEditable: canEditDates,
              ),
            ],
          ),
          Divider(
            color: colors.divider,
            height: 26,
            thickness: 1,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Data prevista',
                style: TextStyle(
                  color: colors.textLabel,
                  fontSize: 14,
                ),
              ),
              _buildDateRow(
                finishedDate,
                colors,
                onTap: onEndDateTap,
                isEditable: canEditDates,
              ),
            ],
          ),
          Divider(
            color: colors.divider,
            height: 26,
            thickness: 1,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Status',
                style: TextStyle(
                  color: colors.textLabel,
                  fontSize: 14,
                ),
              ),
              InkWell(
                onTap: canEditStatus ? onStatusTap : null,
                borderRadius: BorderRadius.circular(6),
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: canEditStatus ? 10 : 14,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        statusLabel,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (canEditStatus) ...[
                        const SizedBox(width: 4),
                        const Icon(
                          Icons.keyboard_arrow_down,
                          color: Colors.white,
                          size: 16,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
          Divider(
            color: colors.divider,
            height: 26,
            thickness: 1,
          ),
          _buildInfoRow(
            label: 'Agendado por',
            value: scheduledBy,
            colors: colors,
          ),
        ],
      ),
    );
  }
}
