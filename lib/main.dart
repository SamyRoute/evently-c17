import 'package:evently_c17/core/app_routes.dart';
import 'package:evently_c17/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

import 'core/app_theme.dart';
import 'features/main_layout/main_layout_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      debugShowCheckedModeBanner: false,
      title: 'Evently',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.light,
      initialRoute: AppRoutes.home,
      routes: {AppRoutes.home: (context) => MainLayoutScreen()},
    );
  }
}
