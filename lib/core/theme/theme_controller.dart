import 'package:flutter/material.dart';
import '../../data/repositories/app_preferences_repository.dart';

class ThemeController extends ValueNotifier<ThemeMode> {
  ThemeController._internal(super.value);

  static final ThemeController instance = ThemeController._internal(
    ThemeMode.dark,
  );

  final AppPreferencesRepository _preferencesRepository =
      AppPreferencesRepository();

  Future<void> loadTheme() async {
    value = await _preferencesRepository.getThemeMode();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    if (value == mode) return;
    value = mode;
    await _preferencesRepository.saveThemeMode(mode);
  }
}
