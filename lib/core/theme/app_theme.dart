import 'package:flutter/material.dart';

import 'colors.dart';

abstract final class AppTheme {
  static ThemeData get appTheme => darkTheme;

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: AppColors.primary,
      scaffoldBackgroundColor: AppColors.darkOpacity,
      colorScheme: const ColorScheme(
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
      tabBarTheme: TabBarThemeData(
        dividerColor: AppColors.transparent,
        indicatorSize: TabBarIndicatorSize.tab,
        indicator: BoxDecoration(
          color: AppColors.onPrimary,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.onPrimary, width: 1.5),
        ),
        labelColor: AppColors.primary,
        unselectedLabelColor: AppColors.onPrimary,
        labelStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w700,
        ),
        unselectedLabelStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
        overlayColor: const WidgetStatePropertyAll(AppColors.transparent),
      ),
      appBarTheme: const AppBarTheme(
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
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColors.primary,
          ),
        ),
      ),

      dividerTheme: const DividerThemeData(thickness: 1, color: AppColors.onPrimary),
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
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        showSelectedLabels: false,
        showUnselectedLabels: false,
        selectedIconTheme: IconThemeData(size: 28),
        unselectedIconTheme: IconThemeData(size: 28),
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.darkGray,
        unselectedItemColor: AppColors.white,
        selectedItemColor: AppColors.onPrimary,
      ),
    );
  }
}
