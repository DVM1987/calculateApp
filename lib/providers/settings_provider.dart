import 'package:flutter/material.dart';

class SettingsProvider extends ChangeNotifier {
  bool _isSoundEnabled = true;
  String _themeMode = 'Dark';

  bool get isSoundEnabled => _isSoundEnabled;
  String get themeMode => _themeMode;

  void toggleSound(bool value) {
    _isSoundEnabled = value;
    notifyListeners();
  }

  void setTheme(String theme) {
    _themeMode = theme;
    notifyListeners();
  }
}
