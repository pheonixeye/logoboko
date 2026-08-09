import 'dart:async';

import 'package:flutter/material.dart';
import 'package:logoboko/services/hive_service.dart';

class PxTheme extends ChangeNotifier {
  PxTheme() {
    unawaited(_loadTheme());
  }

  ThemeMode _mode = ThemeMode.light;
  ThemeMode get mode => _mode;

  void toggleTheme() {
    _mode = _mode.toggle();
    unawaited(_saveTheme(_mode));
    notifyListeners();
  }

  Future<void> _saveTheme(ThemeMode mode) async {
    await HiveService().add('theme', mode.name);
  }

  Future<void> _loadTheme() async {
    final val = HiveService().get('theme');
    if (val != null) {
      _mode = _mode.fromString(val);
      notifyListeners();
    }
  }

  bool get isDarkTheme => _mode == ThemeMode.dark;
}

extension Toggler on ThemeMode {
  ThemeMode toggle() {
    return this == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
  }

  ThemeMode fromString(String value) {
    return switch (value) {
      'dark' => ThemeMode.dark,
      'light' => ThemeMode.light,
      _ => ThemeMode.light,
    };
  }
}
