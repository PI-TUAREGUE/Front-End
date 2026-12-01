import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../models/service.dart';
import '../../../viewmodels/service_viewmodel.dart';

class CreateAppointmentServicesPicker extends StatelessWidget {
  final ServiceViewModel serviceViewModel;
  final List<String> selectedServiceIds;
  final ValueChanged<String> onServiceToggled;

  const CreateAppointmentServicesPicker({
    super.key,
    required this.serviceViewModel,
    required this.selectedServiceIds,
    required this.onServiceToggled,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final isDark = context.isDarkTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Serviços',
          style: TextStyle(
            color: colors.textPrimary,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 10),
        ListenableBuilder(
          listenable: serviceViewModel,
          builder: (context, _) {
            if (serviceViewModel.isLoading) {
              return Center(
                child: CircularProgressIndicator(color: colors.primary),
              );
            }

            final services = serviceViewModel.services
                .where((s) => s.status == ServiceStatus.active)
                .toList();

            if (services.isEmpty) {
              return Text(
                'Nenhum serviço ativo disponível no momento.',
                style: TextStyle(color: colors.textMuted, fontSize: 13),
              );
            }

            return Wrap(
              spacing: 8,
              runSpacing: 8,
              children: services.map((s) {
                final isSelected = selectedServiceIds.contains(s.id);
                return FilterChip(
                  selected: isSelected,
                  label: Text(s.name),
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
                  onSelected: (_) => onServiceToggled(s.id),
                );
              }).toList(),
            );
          },
        ),
      ],
    );
  }
}
