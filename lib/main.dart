import 'package:evently_c17/core/app_routes.dart';
import 'package:evently_c17/l10n/app_localizations.dart';
import 'package:evently_c17/providers/events_provider.dart';
import 'package:evently_c17/providers/lang_provider.dart';
import 'package:evently_c17/providers/theme_provider.dart';
import 'package:evently_c17/providers/user_provider.dart';
import 'package:evently_c17/ui/add_event/screens/add_event_screen.dart';
import 'package:evently_c17/ui/auth/screens/login_screen.dart';
import 'package:evently_c17/ui/auth/screens/register_screen.dart';
import 'package:evently_c17/ui/main_layout/main_layout_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:toastification/toastification.dart';

import 'core/app_theme.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Provider.debugCheckInvalidValueType = null;
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<ThemeProvider>(create: (_) => ThemeProvider()),
        ChangeNotifierProvider<LangProvider>(create: (_) => LangProvider()),
        ChangeNotifierProvider<UserProvider>(create: (_) => UserProvider()),
        ChangeNotifierProvider<EventsProvider>(create: (_) => EventsProvider()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final langProvider = Provider.of<LangProvider>(context);

    return ToastificationWrapper(
      child: MaterialApp(
        locale: Locale(langProvider.currentLang),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        debugShowCheckedModeBanner: false,
        title: 'Evently',
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        // themeMode: themeProvider.currentTheme,
        themeMode: ThemeMode.light,

        initialRoute: AppRoutes.login,
        routes: {
          AppRoutes.home: (context) => MainLayoutScreen(),
          AppRoutes.login: (context) => LoginScreen(),
          AppRoutes.register: (context) => RegisterScreen(),
          AppRoutes.addEvent: (context) => AddEventScreen(),
        },
      ),
    );
  }
}
