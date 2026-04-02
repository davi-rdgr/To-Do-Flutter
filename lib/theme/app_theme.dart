import 'package:flutter/material.dart';

class AppTheme {
  static const primaryColor = Color.fromARGB(255, 114, 107, 247);
  static const secondaryColor = Color(0xFF06B6D4);
  static const backgroundColor = Color(0xFFF8FAFC);
  static const surfaceColor = Colors.white;
  static const textColor = Color(0xFF0F172A);

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,

    colorScheme: ColorScheme(
      brightness: Brightness.light,
      primary: primaryColor,
      onPrimary: Colors.white,
      secondary: secondaryColor,
      onSecondary: Colors.white,
      error: Colors.red,
      onError: Colors.white,
      surface: surfaceColor,
      onSurface: textColor,
      background: backgroundColor,
      onBackground: textColor,
    ),

    scaffoldBackgroundColor: backgroundColor,

    appBarTheme: const AppBarTheme(
      backgroundColor: primaryColor,
      foregroundColor: Colors.white,
      //centerTitle: true,
      elevation: 2,
    ),

    tabBarTheme: const TabBarThemeData(
      labelColor: primaryColor,
      unselectedLabelColor: textColor,
      indicatorColor: primaryColor,
    ),

    cardTheme: CardThemeData(
      color: surfaceColor,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),

    textTheme: const TextTheme(
      titleLarge: TextStyle(fontWeight: FontWeight.bold),
      bodyMedium: TextStyle(fontSize: 14),
    ),

    drawerTheme: const DrawerThemeData(
      //backgroundColor: primaryColor,
      surfaceTintColor: Colors.white,
    ),

    listTileTheme: ListTileThemeData(
      iconColor: Colors.black,
      textColor: Colors.black,
      selectedColor: Colors.blue,
      selectedTileColor: Colors.blue.withOpacity(0.1),
    ),
  );
}
