import 'package:flutter/material.dart';
import 'package:flutter_venturo/modul_4/controllers/auth/register_controller.dart';
import 'package:flutter_venturo/modul_4/core/color/app_color.dart';
import 'package:flutter_venturo/modul_4/core/fonts/app_text_style.dart';
import 'package:flutter_venturo/modul_4/core/utils/size_extension.dart';
import 'package:flutter_venturo/modul_4/core/widget/button.dart';
import 'package:flutter_venturo/modul_4/core/widget/textfield.dart';
import 'package:flutter_venturo/modul_4/routes/route_name.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class RegisterPage extends StatelessWidget {
  final controller = Get.find<RegisterController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.secondary,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 99.w),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Sign Up",
                  style: GoogleFonts.lato(textStyle: AppTextStyle.headerThird),
                ),
                SizedBox(height: 129.h),

                Container(
                  clipBehavior: Clip.none,
                  padding: EdgeInsets.symmetric(
                    horizontal: 84.w,
                    vertical: 146.h,
                  ),

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20.r),
                    color: AppColor.secondary,
                    boxShadow: [
                      BoxShadow(
                        color: AppColor.primary,
                        offset: Offset(0, 2),
                        blurRadius: 6,
                      ),
                    ],
                  ),

                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          CustomTextField(
                            onChanged: (_) {},
                            label: "Username",
                            controller: controller.usernamecontroller,
                            hintText: "Username",
                            enabled: true,
                          ),
                          SizedBox(height: 65.h),
                          CustomTextField(
                            onChanged: (_) {},
                            label: "Email",
                            controller: controller.emailcontroller,
                            hintText: "Email",

                            enabled: true,
                          ),
                          SizedBox(height: 65.h),
                          CustomTextField(
                            onChanged: (_) {},
                            label: "Password",
                            controller: controller.passwordcontroller,
                            hintText: "Password",

                            enabled: true,
                          ),
                        ],
                      ),
                      SizedBox(height: 115.h),
                      Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Expanded(
                                child: CustomButton(
                                  onPressed: controller.submit,
                                  label: "Sign Up",
                                ),
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Do you have an account?",
                                style: GoogleFonts.lato(
                                  textStyle: AppTextStyle.bodyPrimarySmall,
                                ),
                              ),
                              TextButton(
                                onPressed: () => Get.offNamed(RouteName.login),
                                child: Text(
                                  "Login",
                                  style: GoogleFonts.lato(
                                    textStyle: AppTextStyle.bodyPrimarySmall,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
