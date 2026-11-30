import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Manages the application [ThemeMode] with optional [SharedPreferences] persistence.
class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit({SharedPreferences? prefs})
    : _prefs = prefs,
      super(_loadInitialTheme(prefs));

  static const String _storageKey = 'app_theme_mode';
  final SharedPreferences? _prefs;

  static ThemeMode _loadInitialTheme(SharedPreferences? prefs) {
    final stored = prefs?.getString(_storageKey);
    switch (stored) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      case 'system':
      default:
        return ThemeMode.system;
    }
  }

  /// Updates the active [ThemeMode] and persists it when storage is available.
  Future<void> setThemeMode(ThemeMode mode) async {
    emit(mode);
    final value = switch (mode) {
      ThemeMode.light => 'light',
      ThemeMode.dark => 'dark',
      ThemeMode.system => 'system',
    };
    await _prefs?.setString(_storageKey, value);
  }
}
