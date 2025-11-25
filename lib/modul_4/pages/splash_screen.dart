import 'package:flutter/material.dart';
import 'package:flutter_venturo/modul_4/controllers/splash_controller.dart';
import 'package:flutter_venturo/modul_4/core/color/app_color.dart';
import 'package:get/get.dart';

import 'package:google_fonts/google_fonts.dart';

import '../core/fonts/app_text_style.dart';

class SplashScreen extends GetView<SplashController> {
  const SplashScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.secondary,
      body: Center(
        child: Text(
          'Library App',
          style: GoogleFonts.kavoon(textStyle: AppTextStyle.headerThird),
        ),
      ),
    );
  }
}
