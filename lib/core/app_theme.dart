import 'package:evently_c15/core/app_colors.dart';
import 'package:evently_c15/core/app_styles.dart';
import 'package:flutter/material.dart';

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    focusColor: AppColors.whiteBgColor,
    cardColor: AppColors.whiteColor,
    primaryColor: AppColors.primaryLight,
    iconTheme: IconThemeData(color: AppColors.primaryLight),
    scaffoldBackgroundColor: AppColors.whiteColor,
    appBarTheme: const AppBarTheme(
      iconTheme: IconThemeData(color: AppColors.primaryLight),
    ),

    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      showUnselectedLabels: true,
      elevation: 0,
      selectedItemColor: AppColors.whiteColor,
      selectedLabelStyle: AppStyles.bold12White,
      unselectedLabelStyle: AppStyles.bold12White,
      backgroundColor: AppColors.transparentColor,
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.primaryLight,
      foregroundColor: AppColors.whiteColor,

      shape: StadiumBorder(
        // side: BorderSide(color: AppColors.whiteColor, width: 4),
      ),
    ),
    textTheme: TextTheme(
      headlineLarge: AppStyles.bold20Black,
      headlineMedium: AppStyles.bold20Black,
      headlineSmall: AppStyles.medium16Primary,
      bodyLarge: AppStyles.bold16Black,
      titleLarge: AppStyles.bold20Primary,
      titleSmall: AppStyles.regular14White,
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    primaryColor: AppColors.primaryDark,
    focusColor: AppColors.primaryLight,
    cardColor: AppColors.primaryDark,
    scaffoldBackgroundColor: AppColors.primaryDark,
    iconTheme: IconThemeData(color: AppColors.primaryLight),

    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColors.transparentColor,
      elevation: 0,
      showUnselectedLabels: true,
      selectedItemColor: AppColors.whiteColor,
      selectedLabelStyle: AppStyles.bold12White,
      unselectedLabelStyle: AppStyles.bold12White,
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.primaryLight,
      foregroundColor: AppColors.whiteColor,
      shape: StadiumBorder(
        side: BorderSide(color: AppColors.whiteColor, width: 4),
      ),
    ),
    textTheme: TextTheme(
      headlineLarge: AppStyles.bold20White,
      headlineMedium: AppStyles.bold20Black,
      headlineSmall: AppStyles.medium16White,
      bodyLarge: AppStyles.bold16White,
      titleLarge: AppStyles.bold20Primary,
    ),
  );
}
