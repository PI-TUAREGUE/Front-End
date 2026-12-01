import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class AppointmentHeaderImage extends StatelessWidget {
  final VoidCallback? onBackPressed;

  const AppointmentHeaderImage({
    super.key,
    this.onBackPressed,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final isDark = context.isDarkTheme;

    return Stack(
      children: [
        ColorFiltered(
          colorFilter: const ColorFilter.matrix(<double>[
            0.13, 0.43, 0.04, 0, 0,
            0.13, 0.43, 0.04, 0, 0,
            0.13, 0.43, 0.04, 0, 0,
            0, 0, 0, 1, 0,
          ]),
          child: Image.asset(
            'assets/images/carroTelaAgendamento.jpg',
            height: 380,
            width: double.infinity,
            fit: BoxFit.cover,
            alignment: Alignment.topCenter,
          ),
        ),
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: isDark
                    ? [
                        const Color(0x80000000),
                        const Color(0x33000000),
                        const Color(0xD9000000),
                        colors.background,
                      ]
                    : [
                        const Color(0x80000000),
                        const Color(0x1A000000),
                        colors.background.withValues(alpha: 0.78),
                        colors.background,
                      ],
                stops: const [0.0, 0.35, 0.75, 1.0],
              ),
            ),
          ),
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 12,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                InkWell(
                  onTap: onBackPressed ?? () => Navigator.of(context).pop(),
                  borderRadius: BorderRadius.circular(24),
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: const Color(0x99141416),
                      border: Border.all(
                        color: const Color(0xFFE59828),
                        width: 1.5,
                      ),
                    ),
                    child: const Icon(
                      Icons.chevron_left,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Text(
                      'Visualizar',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Agendamento',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
