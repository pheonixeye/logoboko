import 'package:flutter/material.dart';

class PxTheme extends ChangeNotifier {
  ThemeMode _mode = ThemeMode.light;
  ThemeMode get mode => _mode;

  void toggleTheme() {
    _mode = _mode.toggle();
    notifyListeners();
  }
}

extension Toggler on ThemeMode {
  ThemeMode toggle() {
    return this == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
  }
}
