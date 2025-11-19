import 'package:flutter/material.dart';
import 'package:todo_app/theme/app_color.dart';

ThemeData lightMode = ThemeData(
  colorScheme: ColorScheme.light(
    brightness: Brightness.light,
    background: AppColor().lightBackground,
    primary: AppColor().lightPrimary,
    secondary: AppColor().lightSecondary,
    tertiary: AppColor().lightTertiary,
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.cyan,
    titleTextStyle: TextStyle(
      color: Colors.white,
      fontSize: 20,
      fontWeight: FontWeight.w600,
    ),
    centerTitle: true,
    elevation: 0,
  ),
);

ThemeData darkMode = ThemeData(
  colorScheme: ColorScheme.dark(
    brightness: Brightness.dark,
    background: AppColor().darkBackground,
    primary: AppColor().darkPrimary,
    tertiary: AppColor().darkTertiary,
    secondary: AppColor().darkSecondary,
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.black,
    titleTextStyle: TextStyle(
      color: Colors.white,
      fontSize: 20,
      fontWeight: FontWeight.w600,
    ),
    centerTitle: true,
    elevation: 0,
  ),
);
