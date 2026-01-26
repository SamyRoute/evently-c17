import 'package:flutter/material.dart';

extension StringExtension on String {
  String getThemedImagePath(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    if (isDark) {
      return replaceAll('light', 'dark');
    } else {
      return replaceAll('dark', 'light');
    }
  }
}
