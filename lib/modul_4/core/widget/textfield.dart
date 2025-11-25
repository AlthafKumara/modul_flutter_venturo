import 'package:flutter/material.dart';
import 'package:flutter_venturo/modul_4/core/color/app_color.dart';
import 'package:flutter_venturo/modul_4/core/fonts/app_text_style.dart';
import '../utils/size_extension.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomTextField extends StatelessWidget {
  final String hintText;
  final TextInputType keyboardType;
  final String label;
  final Widget? suffixIcon;
  final bool? obscureText;
  final int? maxLines;
  final void Function(String) onChanged;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final bool enabled;
  const CustomTextField({
    super.key,
    required this.label,
    required this.controller,
    required this.hintText,
    required this.enabled,
    required this.onChanged,
    this.keyboardType = TextInputType.text,
    this.suffixIcon,
    this.obscureText,
    this.validator,
    this.maxLines,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.lato(textStyle: AppTextStyle.bodyPrimaryMedium),
        ),
        SizedBox(height: 16.h),
        TextFormField(
          maxLines: maxLines ?? 1,
          obscureText: obscureText ?? false,
          controller: controller,
          onChanged: (value) => onChanged(value),
          style: GoogleFonts.lato(textStyle: AppTextStyle.bodyPrimaryMedium),
          decoration: InputDecoration(
            contentPadding: EdgeInsetsDirectional.symmetric(
              vertical: 30.h,
              horizontal: 20.w,
            ),
            hintText: hintText,
            hintStyle: GoogleFonts.lato(
              textStyle: AppTextStyle.bodyPrimarySmall,
            ),

            suffixIcon: suffixIcon != null
                ? Padding(
                    padding: EdgeInsets.only(left: 8.w, right: 16.w),
                    child: suffixIcon,
                  )
                : null,
            suffixIconConstraints: const BoxConstraints(
              minWidth: 24,
              minHeight: 24,
            ),

            // BORDER
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(11),
              borderSide: BorderSide(color: AppColor.primary),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(11),
              borderSide: BorderSide(color: AppColor.primary),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(11),
              borderSide: BorderSide(color: AppColor.primary, width: 1.5),
            ),

            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(11),
              borderSide: BorderSide(color: Color(0xFFE0E0E0)),
            ),
          ),
        ),
      ],
    );
  }
}
