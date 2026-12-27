import 'package:evently_app/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static ThemeData getLightTheme(String languageCode) {
    final textTheme = languageCode == 'ar'
        ? GoogleFonts.cairoTextTheme(
            const TextTheme(
              headlineLarge: TextStyle(color: LightColors.black),
              headlineMedium: TextStyle(color: LightColors.black),
              bodyLarge: TextStyle(color: LightColors.black),
              bodyMedium: TextStyle(color: LightColors.black),
            ),
          )
        : GoogleFonts.interTextTheme(
            const TextTheme(
              headlineLarge: TextStyle(color: LightColors.black),
              headlineMedium: TextStyle(color: LightColors.black),
              bodyLarge: TextStyle(color: LightColors.black),
              bodyMedium: TextStyle(color: LightColors.black),
            ),
          );

    return ThemeData(
      scaffoldBackgroundColor: LightColors.background,
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: LightColors.primary,
        onPrimary: LightColors.white,
        secondary: LightColors.black,
        onSecondary: LightColors.white,
        error: LightColors.red,
        onError: LightColors.white,
        surface: LightColors.white,
        onSurface: LightColors.black,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: LightColors.background,
        centerTitle: true,
        elevation: 0,
        iconTheme: IconThemeData(color: LightColors.black),
      ),
      bottomAppBarTheme: const BottomAppBarThemeData(
        color: LightColors.primary,
        elevation: 0,
        shape: CircularNotchedRectangle(),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        elevation: 0,
        backgroundColor: LightColors.primary,
        selectedItemColor: LightColors.white,
        unselectedItemColor: Color(0xB3FFFFFF),
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: true,
        showUnselectedLabels: true,
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: LightColors.primary,
        foregroundColor: LightColors.white,
        shape: CircleBorder(
          side: BorderSide(color: LightColors.white, width: 5),
        ),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: LightColors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
      ),
      textTheme: textTheme,
      useMaterial3: true,
    );
  }

  static ThemeData getDarkTheme(String languageCode) {
    final textTheme = languageCode == 'ar'
        ? GoogleFonts.cairoTextTheme(
            const TextTheme(
              headlineLarge: TextStyle(color: DarkColors.white),
              headlineMedium: TextStyle(color: DarkColors.white),
              bodyLarge: TextStyle(color: DarkColors.white),
              bodyMedium: TextStyle(color: DarkColors.white),
            ),
          )
        : GoogleFonts.interTextTheme(
            const TextTheme(
              headlineLarge: TextStyle(color: DarkColors.white),
              headlineMedium: TextStyle(color: DarkColors.white),
              bodyLarge: TextStyle(color: DarkColors.white),
              bodyMedium: TextStyle(color: DarkColors.white),
            ),
          );

    return ThemeData(
      scaffoldBackgroundColor: DarkColors.background,
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: DarkColors.primaryBlue,
        onPrimary: DarkColors.white,
        secondary: DarkColors.white,
        onSecondary: DarkColors.black,
        error: DarkColors.red,
        onError: DarkColors.white,
        surface: DarkColors.darkGrey,
        onSurface: DarkColors.white,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: DarkColors.background,
        centerTitle: true,
        elevation: 0,
        iconTheme: IconThemeData(color: DarkColors.white),
      ),
      bottomAppBarTheme: const BottomAppBarThemeData(
        color: DarkColors.background,
        elevation: 0,
        shape: CircularNotchedRectangle(),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        elevation: 0,
        backgroundColor: DarkColors.background,
        selectedItemColor: DarkColors.cream,
        unselectedItemColor: Color(0x99F4EBDC),
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: true,
        showUnselectedLabels: true,
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: DarkColors.primary,
        foregroundColor: DarkColors.cream,
        shape: CircleBorder(
          side: BorderSide(color: DarkColors.cream, width: 5),
        ),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: DarkColors.background,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
      ),
      textTheme: textTheme,
      useMaterial3: true,
    );
  }
}
