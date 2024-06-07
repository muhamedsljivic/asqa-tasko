import 'package:task_management_app/constant/app_colors.dart';
import 'package:flutter/material.dart';

final ThemeData lightTheme = ThemeData(
  fontFamily: 'Poppins',
  scaffoldBackgroundColor: kPrimaryColor,
  useMaterial3: false,
  splashColor: kPrimaryColor.withOpacity(0.1),
  highlightColor: kPrimaryColor.withOpacity(0.1),
  colorScheme: ColorScheme.fromSwatch().copyWith(
    secondary: kSecondaryColor.withOpacity(0.1),
  ),
  textSelectionTheme: const TextSelectionThemeData(
    cursorColor: kSecondaryColor,
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: kPrimaryColor,
    elevation: 0,
  ),
);
