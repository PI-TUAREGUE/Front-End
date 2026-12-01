import 'package:flutter/material.dart';

@immutable
class AppColors extends ThemeExtension<AppColors> {
  final Color background;
  final Color surface;
  final Color surfaceElevated;
  final Color card;
  final Color cardSelected;
  final Color cardMuted;
  final Color cardBorder;
  final Color avatarFallbackBg;
  final Color inputFill;
  final Color filterFill;
  final Color textPrimary;
  final Color textSecondary;
  final Color textLabel;
  final Color textMuted;
  final Color textHint;
  final Color iconMuted;
  final Color border;
  final Color borderSubtle;
  final Color borderStrong;
  final Color divider;
  final Color dragHandle;
  final Color primary;
  final Color primaryAccent;
  final Color timelineLine;
  final Color errorSurface;
  final Color errorBorder;
  final Color errorText;
  final Color badgeOverlayBg;

  const AppColors({
    required this.background,
    required this.surface,
    required this.surfaceElevated,
    required this.card,
    required this.cardSelected,
    required this.cardMuted,
    required this.cardBorder,
    required this.avatarFallbackBg,
    required this.inputFill,
    required this.filterFill,
    required this.textPrimary,
    required this.textSecondary,
    required this.textLabel,
    required this.textMuted,
    required this.textHint,
    required this.iconMuted,
    required this.border,
    required this.borderSubtle,
    required this.borderStrong,
    required this.divider,
    required this.dragHandle,
    required this.primary,
    required this.primaryAccent,
    required this.timelineLine,
    required this.errorSurface,
    required this.errorBorder,
    required this.errorText,
    required this.badgeOverlayBg,
  });

  static const AppColors dark = AppColors(
    background: Color(0xFF000000),
    surface: Color(0xFF141416),
    surfaceElevated: Color(0xFF1E1E22),
    card: Color(0xFF28282B),
    cardSelected: Color(0xFF28282D),
    cardMuted: Color(0xFF38383C),
    cardBorder: Colors.transparent,
    avatarFallbackBg: Color(0xFF3E3E42),
    inputFill: Color(0xFF0F0F0F),
    filterFill: Color(0xFF1A1A1E),
    textPrimary: Colors.white,
    textSecondary: Colors.white70,
    textLabel: Colors.white60,
    textMuted: Colors.white54,
    textHint: Colors.white30,
    iconMuted: Colors.white38,
    border: Colors.white24,
    borderSubtle: Color(0xFF26262A),
    borderStrong: Color(0xFF333336),
    divider: Colors.white12,
    dragHandle: Colors.white24,
    primary: Color(0xFFFF7A00),
    primaryAccent: Color(0xFFE58E1A),
    timelineLine: Color(0xFFE59828),
    errorSurface: Color(0xFF381E1E),
    errorBorder: Color(0xFFFF5252),
    errorText: Colors.white,
    badgeOverlayBg: Colors.white10,
  );

  static const AppColors light = AppColors(
    background: Color(0xFFF4F5F7),
    surface: Color(0xFFFFFFFF),
    surfaceElevated: Color(0xFFFFFFFF),
    card: Color(0xFFFFFFFF),
    cardSelected: Color(0xFFFFF4E8),
    cardMuted: Color(0xFFEAECEF),
    cardBorder: Color(0xFFE4E4E7),
    avatarFallbackBg: Color(0xFFE4E4E7),
    inputFill: Color(0xFFFFFFFF),
    filterFill: Color(0xFFFFFFFF),
    textPrimary: Color(0xFF141416),
    textSecondary: Color(0xFF52525B),
    textLabel: Color(0xFF63636E),
    textMuted: Color(0xFF71717A),
    textHint: Color(0xFFA1A1AA),
    iconMuted: Color(0xFF71717A),
    border: Color(0xFFD4D4D8),
    borderSubtle: Color(0xFFE4E4E7),
    borderStrong: Color(0xFFD4D4D8),
    divider: Color(0xFFE4E4E7),
    dragHandle: Color(0xFFD4D4D8),
    primary: Color(0xFFFF7A00),
    primaryAccent: Color(0xFFE58E1A),
    timelineLine: Color(0xFFE59828),
    errorSurface: Color(0xFFFEE2E2),
    errorBorder: Color(0xFFDC2626),
    errorText: Color(0xFF991B1B),
    badgeOverlayBg: Color(0xFFE4E4E7),
  );

  @override
  AppColors copyWith({
    Color? background,
    Color? surface,
    Color? surfaceElevated,
    Color? card,
    Color? cardSelected,
    Color? cardMuted,
    Color? cardBorder,
    Color? avatarFallbackBg,
    Color? inputFill,
    Color? filterFill,
    Color? textPrimary,
    Color? textSecondary,
    Color? textLabel,
    Color? textMuted,
    Color? textHint,
    Color? iconMuted,
    Color? border,
    Color? borderSubtle,
    Color? borderStrong,
    Color? divider,
    Color? dragHandle,
    Color? primary,
    Color? primaryAccent,
    Color? timelineLine,
    Color? errorSurface,
    Color? errorBorder,
    Color? errorText,
    Color? badgeOverlayBg,
  }) {
    return AppColors(
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surfaceElevated: surfaceElevated ?? this.surfaceElevated,
      card: card ?? this.card,
      cardSelected: cardSelected ?? this.cardSelected,
      cardMuted: cardMuted ?? this.cardMuted,
      cardBorder: cardBorder ?? this.cardBorder,
      avatarFallbackBg: avatarFallbackBg ?? this.avatarFallbackBg,
      inputFill: inputFill ?? this.inputFill,
      filterFill: filterFill ?? this.filterFill,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textLabel: textLabel ?? this.textLabel,
      textMuted: textMuted ?? this.textMuted,
      textHint: textHint ?? this.textHint,
      iconMuted: iconMuted ?? this.iconMuted,
      border: border ?? this.border,
      borderSubtle: borderSubtle ?? this.borderSubtle,
      borderStrong: borderStrong ?? this.borderStrong,
      divider: divider ?? this.divider,
      dragHandle: dragHandle ?? this.dragHandle,
      primary: primary ?? this.primary,
      primaryAccent: primaryAccent ?? this.primaryAccent,
      timelineLine: timelineLine ?? this.timelineLine,
      errorSurface: errorSurface ?? this.errorSurface,
      errorBorder: errorBorder ?? this.errorBorder,
      errorText: errorText ?? this.errorText,
      badgeOverlayBg: badgeOverlayBg ?? this.badgeOverlayBg,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceElevated: Color.lerp(surfaceElevated, other.surfaceElevated, t)!,
      card: Color.lerp(card, other.card, t)!,
      cardSelected: Color.lerp(cardSelected, other.cardSelected, t)!,
      cardMuted: Color.lerp(cardMuted, other.cardMuted, t)!,
      cardBorder: Color.lerp(cardBorder, other.cardBorder, t)!,
      avatarFallbackBg: Color.lerp(avatarFallbackBg, other.avatarFallbackBg, t)!,
      inputFill: Color.lerp(inputFill, other.inputFill, t)!,
      filterFill: Color.lerp(filterFill, other.filterFill, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textLabel: Color.lerp(textLabel, other.textLabel, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      textHint: Color.lerp(textHint, other.textHint, t)!,
      iconMuted: Color.lerp(iconMuted, other.iconMuted, t)!,
      border: Color.lerp(border, other.border, t)!,
      borderSubtle: Color.lerp(borderSubtle, other.borderSubtle, t)!,
      borderStrong: Color.lerp(borderStrong, other.borderStrong, t)!,
      divider: Color.lerp(divider, other.divider, t)!,
      dragHandle: Color.lerp(dragHandle, other.dragHandle, t)!,
      primary: Color.lerp(primary, other.primary, t)!,
      primaryAccent: Color.lerp(primaryAccent, other.primaryAccent, t)!,
      timelineLine: Color.lerp(timelineLine, other.timelineLine, t)!,
      errorSurface: Color.lerp(errorSurface, other.errorSurface, t)!,
      errorBorder: Color.lerp(errorBorder, other.errorBorder, t)!,
      errorText: Color.lerp(errorText, other.errorText, t)!,
      badgeOverlayBg: Color.lerp(badgeOverlayBg, other.badgeOverlayBg, t)!,
    );
  }
}

extension AppColorsContext on BuildContext {
  AppColors get appColors =>
      Theme.of(this).extension<AppColors>() ?? AppColors.dark;

  bool get isDarkTheme => Theme.of(this).brightness == Brightness.dark;
}
