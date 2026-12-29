import 'dart:developer';

import 'package:flutter/material.dart' show ThemeMode;
import 'package:shared_preferences/shared_preferences.dart';

/// Remembers the chosen theme. Falls back to the system theme.
class ThemeStore {
  const ThemeStore(this._preferences);

  static const _key = 'settings.themeMode';

  final SharedPreferencesAsync _preferences;

  Future<ThemeMode> read() async {
    try {
      return ThemeMode.values.asNameMap()[await _preferences.getString(_key)] ?? ThemeMode.system;
    } on Object catch (error) {
      log('Could not read the theme', error: error);
      return ThemeMode.system;
    }
  }

  Future<void> write(ThemeMode mode) async {
    try {
      await _preferences.setString(_key, mode.name);
    } on Object catch (error) {
      log('Could not save the theme', error: error);
    }
  }
}
