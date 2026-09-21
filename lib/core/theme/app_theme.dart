import 'package:flutter/material.dart';

import 'colors.dart';

abstract final class AppTheme {
  static ThemeData get appTheme {
    return ThemeData(
      primaryColor: AppColors.primary,
      scaffoldBackgroundColor: AppColors.darkOpacity,
      colorScheme: ColorScheme(
        brightness: Brightness.dark,
        primary: AppColors.primary,
        onPrimary: AppColors.onPrimary,
        secondary: AppColors.white,
        onSecondary: AppColors.white60Opacity,
        error: AppColors.red,
        onError: AppColors.white,
        surface: AppColors.onPrimary,
        onSurface: AppColors.primary,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: AppColors.onPrimary),
        titleTextStyle: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: AppColors.onPrimary,
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          backgroundColor: AppColors.onPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(16),
          ),
          textStyle: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColors.primary,
          ),
        ),
      ),

      dividerTheme: DividerThemeData(thickness: 1, color: AppColors.onPrimary),
      textTheme: const TextTheme(
        ///title on onboarding screen in first page
        bodyLarge: TextStyle(
          fontSize: 36,
          fontWeight: FontWeight.w500,
          color: AppColors.white,
        ),

        ///secondary title on onboarding screen in first page
        bodyMedium: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w400,
          color: AppColors.white60Opacity,
        ),

        ///title on onboarding screen in second page... --- movie name style
        titleLarge: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: AppColors.white,
        ),

        ///secondary title on onboarding screen in second page...
        titleMedium: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w400,
          color: AppColors.white,
        ),

        ///text field text hint style --- see more style
        labelLarge: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: AppColors.white,
        ),

        ///text field text style --- category text style --- profile text style
        labelMedium: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w400,
          color: AppColors.white,
        ),

        /// navigate text auth style
        labelSmall: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: AppColors.white,
        ),

        displayMedium: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: AppColors.primary,
        ),
        displaySmall: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: AppColors.lightGray,
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        showSelectedLabels: false,
        showUnselectedLabels: false,
        selectedIconTheme: const IconThemeData(size: 28),
        unselectedIconTheme: const IconThemeData(size: 28),
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.darkGray,
        unselectedItemColor: AppColors.white,
        selectedItemColor: AppColors.onPrimary,
      ),
    );
  }
}
