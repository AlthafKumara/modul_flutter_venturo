import 'package:flutter_venturo/modul_4/core/color/app_color.dart';
import 'package:flutter_venturo/modul_4/core/fonts/app_text_style.dart';

import '../utils/size_extension.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String label;
  const CustomButton({super.key, required this.onPressed, required this.label});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.symmetric(vertical: 30.h),
        backgroundColor: AppColor.primary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
        ),
      ),
      onPressed: onPressed,
      child: Text(
        label,
        style: GoogleFonts.lato(textStyle: AppTextStyle.headerWhite2),
      ),
    );
  }
}
