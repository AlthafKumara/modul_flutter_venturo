import 'package:flutter/material.dart';
import '../utils/size_extension.dart';

import '../color/app_color.dart';

class AppTextStyle {
  AppTextStyle._();

  // -------------------------- LIGHT THEME -----------------------------s

  static TextStyle headerThird = TextStyle(
    color: AppColor.third,
    fontSize: 128.sp,
    fontWeight: FontWeight.bold,
  );

  static TextStyle headerPrimary = TextStyle(
    color: AppColor.primary,
    fontSize: 70.sp,
    fontWeight: FontWeight.w800,
  );

  static TextStyle headerPrimary2 = TextStyle(
    color: AppColor.primary,
    fontSize: 40.sp,
    fontWeight: FontWeight.w800,
  );

  static TextStyle bodyPrimaryBold = TextStyle(
    color: AppColor.primary,
    fontSize: 40.sp,
    fontWeight: FontWeight.bold,
  );

  static TextStyle bodyPrimaryMedium = TextStyle(
    color: AppColor.primary,
    fontSize: 40.sp,
    fontWeight: FontWeight.w500,
  );

  static TextStyle bodyPrimarySmall = TextStyle(
    color: AppColor.primary,
    fontSize: 32.sp,
    fontWeight: FontWeight.w500,
  );

  static TextStyle bodyPrimaryVerySmall = TextStyle(
    color: AppColor.primary,
    fontSize: 20.sp,
    fontWeight: FontWeight.w500,
  );

  static TextStyle headerWhite2 = TextStyle(
    color: AppColor.white,
    fontSize: 40.sp,
    fontWeight: FontWeight.w800,
  );

  static TextStyle bodyWhitBold = TextStyle(
    color: AppColor.white,
    fontSize: 40.sp,
    fontWeight: FontWeight.bold,
  );

  static TextStyle bodyWhiteMedium = TextStyle(
    color: AppColor.white,
    fontSize: 20.sp,
    fontWeight: FontWeight.w500,
  );
}
