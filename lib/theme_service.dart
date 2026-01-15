import 'package:flutter/material.dart';

class ThemeService extends ChangeNotifier {
  static final ThemeService _instance = ThemeService._internal();
  factory ThemeService() => _instance;
  ThemeService._internal();

  // Default NU Blue
  Color _primaryColor = const Color(0xFF1565C0);

  Color get primaryColor => _primaryColor;

  void changeColor(Color newColor) {
    _primaryColor = newColor;
    notifyListeners(); // <--- This triggers the Real-Time update
  }
}