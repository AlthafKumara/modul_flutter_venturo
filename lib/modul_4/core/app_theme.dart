import 'package:flutter/material.dart';
import 'package:flutter_venturo/modul_4/core/color/app_color.dart';
import 'package:flutter_venturo/modul_4/core/fonts/app_text_style.dart';

class AppTheme {
  AppTheme._();

  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: AppColor.primary,
    scaffoldBackgroundColor: AppColor.white,
    textTheme: TextTheme(
      headlineLarge: AppTextStyle.headerPrimary,
      headlineMedium: AppTextStyle.headerPrimary2,
      bodyLarge: AppTextStyle.bodyPrimaryBold,
      bodyMedium: AppTextStyle.bodyPrimaryMedium,
    ),
  );
}
