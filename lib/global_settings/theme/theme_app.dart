import 'package:flutter/material.dart';

import 'app_colors.dart';

class ThemeApp {
  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: const ColorScheme.light(
      primary: AppColors.lightGreen,
      // Основной цвет (зелёный)
      primaryContainer: AppColors.lightMain,
      // Доп. основной цвет (тёмный)
      secondary: AppColors.secondary,
      // Вторичный цвет (серый)
      secondaryContainer: AppColors.lightYellow,
      // Доп. вторичный (жёлтый)
      surface: AppColors.lightBackground,
      // Фон поверхностей
      background: AppColors.lightBackground,
      // Общий фон
      error: AppColors.lightRed,
      // Цвет ошибок
      onPrimary: AppColors.white,
      // Текст на primary
      onSecondary: AppColors.black,
      // Текст на secondary
      onSurface: AppColors.lightMain,
      // Текст на surface
      onError: AppColors.white, // Текст на error
    ),
    scaffoldBackgroundColor: AppColors.white,
    textTheme: TextTheme(
      displaySmall: TextStyle(
        fontFamily: 'Roboto',
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: AppColors.lightMain,
      ),
      bodySmall: TextStyle(
        fontFamily: 'Roboto',
        fontSize: 16,
        color: AppColors.black.withOpacity(0.6),
      ),
      labelLarge: TextStyle(
        fontFamily: 'Roboto',
        fontSize: 14,
        fontWeight: FontWeight.bold,
        letterSpacing: 0.5,
        color: Colors.white,
      ),
      titleMedium: TextStyle(
        fontFamily: 'Roboto',
        fontSize: 16,
        fontWeight: FontWeight.bold,
        letterSpacing: 0.5,
        color: AppColors.lightMain,
      ),
      bodyLarge: TextStyle(
        fontFamily: 'Roboto',
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: AppColors.secondary.withOpacity(0.6),
      ),
    ),
    appBarTheme: AppBarTheme(
      centerTitle: true,
      backgroundColor: AppColors.white,
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColors.white,
      elevation: 8,
      selectedItemColor: AppColors.lightMain,
      unselectedItemColor: AppColors.lightMain,
      showSelectedLabels: false,
      showUnselectedLabels: false,
      selectedIconTheme: const IconThemeData(size: 24),
      unselectedIconTheme: const IconThemeData(size: 20),
      type: BottomNavigationBarType.fixed,
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.darkMain,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.darkGreen,
      // Основной цвет (светло-зелёный)
      primaryContainer: AppColors.white,
      // Доп. основной цвет (тёмный)
      secondary: AppColors.secondary,
      // Вторичный цвет (серый)
      secondaryContainer: AppColors.darkYellow,
      // Доп. вторичный (жёлтый)
      surface: AppColors.darkBackground,
      // Фон поверхностей
      background: AppColors.darkBackground,
      // Общий фон
      error: AppColors.darkRed,
      // Цвет ошибок
      onPrimary: AppColors.white,
      // Текст на primary
      onSecondary: AppColors.white,
      // Текст на secondary
      onSurface: AppColors.white,
      // Текст на surface
      onError: AppColors.white, // Текст на error
    ),
    textTheme: TextTheme(
      labelLarge: TextStyle(
        fontFamily: 'Roboto',
        fontSize: 14,
        fontWeight: FontWeight.bold,
        letterSpacing: 0.5,
        color: Colors.white,
      ),
      displaySmall: TextStyle(
        fontFamily: 'Roboto',
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: AppColors.white,
      ),
      titleMedium: TextStyle(
        fontFamily: 'Roboto',
        fontSize: 16,
        fontWeight: FontWeight.bold,
        letterSpacing: 0.5,
        color: AppColors.white,
      ),
      bodySmall: TextStyle(
        fontFamily: 'Roboto',
        fontSize: 16,
        color: AppColors.secondary,
      ),
      bodyLarge: TextStyle(
        fontFamily: 'Roboto',
        fontWeight: FontWeight.bold,
        fontSize: 20,
        color: AppColors.secondary.withOpacity(0.6),
      ),
    ),
    appBarTheme: AppBarTheme(
      centerTitle: true,
      backgroundColor: AppColors.darkMain,
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColors.darkMain,
      elevation: 8,
      selectedItemColor: AppColors.white,
      unselectedItemColor: AppColors.white,
      showSelectedLabels: false,
      showUnselectedLabels: false,
      selectedIconTheme: const IconThemeData(size: 24),
      unselectedIconTheme: const IconThemeData(size: 20),
      type: BottomNavigationBarType.fixed,
    ),
  );
}
