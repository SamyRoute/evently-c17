import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_text_styles.dart';

class AppTheme {
  static ThemeData get lightTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.primaryLight,
        textStyle: AppTextStyles.titleMedium.copyWith(
          decoration: TextDecoration.underline,
        ),
      ),
    ),
    iconButtonTheme: IconButtonThemeData(
      style: IconButton.styleFrom(
        padding: EdgeInsets.zero,
        foregroundColor: AppColors.primaryLight,
        backgroundColor: AppColors.white,
        alignment: Alignment.center,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(width: 2, color: AppColors.strokeLight),
        ),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        minimumSize: Size(double.infinity, 55),
        shape: RoundedSuperellipseBorder(
          side: BorderSide(color: AppColors.strokeLight),
          borderRadius: BorderRadius.circular(16),
        ),
        backgroundColor: AppColors.primaryLight,
        foregroundColor: AppColors.white,
      ),
    ),
    inputDecorationTheme: InputDecorationThemeData(
      prefixIconColor: AppColors.secondaryLight,
      suffixIconColor: AppColors.secondaryLight,
      fillColor: AppColors.white,
      filled: true,
      labelStyle: AppTextStyles.labelSmall.copyWith(
        color: AppColors.secondaryLight,
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.errorLight),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.primaryLight),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.errorLight),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.strokeLight),
      ),
    ),
    colorScheme: const ColorScheme.light(
      outline: AppColors.strokeLight,
      primary: AppColors.primaryLight,
      onPrimary: AppColors.white,
      secondary: AppColors.secondaryLight,
      onSecondary: AppColors.white,
      surface: AppColors.surfaceLight,
      onSurface: AppColors.onSurfaceLight,
      error: AppColors.errorLight,
      onError: AppColors.white,
    ),

    scaffoldBackgroundColor: AppColors.backgroundLight,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.backgroundLight,
      elevation: 0,
      centerTitle: true,
    ),
    cardColor: AppColors.backgroundLight,
    cardTheme: CardThemeData(
      clipBehavior: Clip.antiAlias,
      shape: RoundedSuperellipseBorder(
        borderRadius: BorderRadius.circular(15),
        side: BorderSide(width: .6, color: AppColors.strokeLight),
      ),
    ),
    textTheme: TextTheme(
      headlineLarge: AppTextStyles.headlineLarge.copyWith(
        color: AppColors.onSurfaceLight,
      ),
      labelMedium: AppTextStyles.labelMedium.copyWith(
        color: AppColors.primaryLight,
      ),
      labelSmall: AppTextStyles.labelSmall.copyWith(
        color: AppColors.secondaryLight,
      ),
      headlineMedium: AppTextStyles.headlineMedium.copyWith(
        color: AppColors.onSurfaceLight,
      ),
      headlineSmall: AppTextStyles.headlineSmall.copyWith(
        color: AppColors.onSurfaceLight,
      ),
      titleLarge: AppTextStyles.titleLarge.copyWith(
        color: AppColors.onSurfaceLight,
      ),
      titleMedium: AppTextStyles.titleMedium.copyWith(
        color: AppColors.onSurfaceLight,
      ),
      titleSmall: AppTextStyles.titleSmall.copyWith(
        color: AppColors.onSurfaceLight,
      ),
      bodyLarge: AppTextStyles.bodyLarge.copyWith(
        color: AppColors.onSurfaceLight,
      ),
      bodyMedium: AppTextStyles.bodyMedium.copyWith(
        color: AppColors.secondaryLight,
      ),
      bodySmall: AppTextStyles.bodySmall.copyWith(
        color: AppColors.onSurfaceLight,
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.primaryLight,
      foregroundColor: AppColors.white,
      shape: CircleBorder(),
    ),
    tabBarTheme: TabBarThemeData(
      labelColor: AppColors.white,
      unselectedLabelColor: AppColors.primaryLight,
      unselectedLabelStyle: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.normal,
      ),
      labelStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
      indicator: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(15),
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: AppColors.white,
      elevation: 0,
      indicatorColor: Colors.transparent,
      labelBehavior: NavigationDestinationLabelBehavior.onlyShowSelected,
      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return const TextStyle(
            color: AppColors.primaryLight,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          );
        }
        return null;
      }),
      iconTheme: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return const IconThemeData(color: AppColors.primaryLight, size: 28);
        }
        return const IconThemeData(color: AppColors.black, size: 28);
      }),
    ),
  );

  static ThemeData get darkTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    cardTheme: CardThemeData(
      clipBehavior: Clip.antiAlias,
      shape: RoundedSuperellipseBorder(
        borderRadius: BorderRadius.circular(15),
        side: BorderSide(width: .6, color: AppColors.strokeDark),
      ),
    ),
    inputDecorationTheme: InputDecorationThemeData(
      prefixIconColor: AppColors.grey,
      suffixIconColor: AppColors.grey,
      fillColor: AppColors.surfaceDark,
      filled: true,
      labelStyle: AppTextStyles.labelSmall.copyWith(
        color: AppColors.secondaryDark,
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.errorDark),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.primaryDark),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.errorDark),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.strokeDark),
      ),
    ),

    iconButtonTheme: IconButtonThemeData(
      style: IconButton.styleFrom(
        padding: EdgeInsets.zero,
        foregroundColor: AppColors.primaryDark,
        backgroundColor: AppColors.surfaceDark,
        alignment: Alignment.center,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(width: 2, color: AppColors.strokeDark),
        ),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        minimumSize: Size(double.infinity, 55),
        shape: RoundedSuperellipseBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: AppColors.strokeDark),
        ),
        backgroundColor: AppColors.primaryDark,
        foregroundColor: AppColors.white,
      ),
    ),
    colorScheme: const ColorScheme.dark(
      outline: AppColors.strokeDark,
      primary: AppColors.primaryDark,
      onPrimary: AppColors.white,
      secondary: AppColors.secondaryDark,
      onSecondary: AppColors.white,
      surface: AppColors.surfaceDark,
      onSurface: AppColors.onSurfaceDark,
      error: AppColors.errorDark,
      onError: AppColors.white,
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.primaryDark,
        textStyle: AppTextStyles.titleMedium.copyWith(
          decoration: TextDecoration.underline,
        ),
      ),
    ),
    cardColor: AppColors.backgroundDark,
    scaffoldBackgroundColor: AppColors.backgroundDark,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.backgroundDark,
      elevation: 0,
      centerTitle: true,
    ),
    textTheme: TextTheme(
      headlineLarge: AppTextStyles.headlineLarge.copyWith(
        color: AppColors.onSurfaceDark,
      ),
      labelMedium: AppTextStyles.labelMedium.copyWith(color: AppColors.white),
      headlineMedium: AppTextStyles.headlineMedium.copyWith(
        color: AppColors.onSurfaceDark,
      ),
      headlineSmall: AppTextStyles.headlineSmall.copyWith(
        color: AppColors.onSurfaceDark,
      ),
      titleLarge: AppTextStyles.titleLarge.copyWith(
        color: AppColors.onSurfaceDark,
      ),
      titleMedium: AppTextStyles.titleMedium.copyWith(
        color: AppColors.onSurfaceDark,
      ),
      titleSmall: AppTextStyles.titleSmall.copyWith(
        color: AppColors.onSurfaceDark,
      ),
      bodyLarge: AppTextStyles.bodyLarge.copyWith(
        color: AppColors.onSurfaceDark,
      ),
      bodyMedium: AppTextStyles.bodyMedium.copyWith(
        color: AppColors.onSurfaceDark,
      ),
      bodySmall: AppTextStyles.bodySmall.copyWith(
        color: AppColors.onSurfaceDark,
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.primaryDark,
      foregroundColor: AppColors.white,
    ),

    tabBarTheme: TabBarThemeData(
      labelColor: AppColors.white,
      unselectedLabelColor: AppColors.primaryDark,
      unselectedLabelStyle: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.normal,
        color: AppColors.onBackgroundDark,
      ),
      labelStyle: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.bold,
        // color: AppColors.onBackgroundDark,
      ),
      indicator: BoxDecoration(
        color: AppColors.primaryDark,
        borderRadius: BorderRadius.circular(15),
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: AppColors.backgroundDark,
      elevation: 0,
      indicatorColor: Colors.transparent,
      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return const TextStyle(
            color: AppColors.primaryDark,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          );
        }
        return const TextStyle(
          color: AppColors.primaryDark,
          fontWeight: FontWeight.bold,
          fontSize: 14,
        );
      }),
    ),
  );
}
