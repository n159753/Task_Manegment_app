import 'package:flutter/material.dart';
import 'package:tasky/core/colors/colors.dart';

final ThemeData lightTheme = ThemeData(
  brightness: Brightness.light,
  scaffoldBackgroundColor: Colors.white,
  primaryColor: AppColors.primaryColor,
  secondaryHeaderColor: AppColors.secondaryColor,
  textTheme: const TextTheme(
    bodyMedium: TextStyle(color: AppColors.textColor),
    bodyLarge: TextStyle(color: Colors.black),
    
  ),
);

final ThemeData darkTheme = ThemeData(
  brightness: Brightness.dark,
  scaffoldBackgroundColor: AppColors.backgroundColor,
  primaryColor: AppColors.primaryColor,
  secondaryHeaderColor: AppColors.secondaryColor,
  textTheme: const TextTheme(
    bodyMedium: TextStyle(color: AppColors.textColor),
    bodyLarge: TextStyle(color: Colors.white),
  ),
);
