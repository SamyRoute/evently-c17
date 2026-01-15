import 'package:flutter/material.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode currentTheme = ThemeMode.light;

  void toggleTheme(ThemeMode theme) {
    currentTheme = theme;
    print("in toggleTheme");
    notifyListeners();
  }
}
