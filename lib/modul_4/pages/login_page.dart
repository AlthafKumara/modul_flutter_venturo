import 'package:flutter_venturo/modul_4/controllers/auth/login_controller.dart';
import 'package:flutter_venturo/modul_4/core/color/app_color.dart';
import 'package:flutter_venturo/modul_4/core/fonts/app_text_style.dart';
import 'package:flutter_venturo/modul_4/core/widget/button.dart';
import 'package:flutter_venturo/modul_4/core/widget/textfield.dart';
import 'package:flutter_venturo/modul_4/routes/route_name.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../core/utils/size_extension.dart';

class LoginPage extends StatelessWidget {
  final controller = Get.find<LoginController>();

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
                  "Login",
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
                            label: "Email",
                            controller: controller.emailcontroller,
                            hintText: "Email",
                            enabled: true,
                          ),
                          SizedBox(height: 65.h),
                          Obx(
                            () => CustomTextField(
                              onChanged: (_) {},
                              label: "Password",
                              controller: controller.passwordcontroller,
                              hintText: "Password",
                              obscureText: controller.isObsecure.value,
                              enabled: true,
                              suffixIcon: IconButton(
                                onPressed: controller.obsecure,
                                icon: Icon(
                                  size: 50.sp,
                                  controller.isObsecure.value
                                      ? Icons.visibility
                                      : Icons.visibility_off,
                                ),
                                color: AppColor.primary,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 311.h),
                      Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Expanded(
                                child: CustomButton(
                                  onPressed: controller.submit,
                                  label: "Login",
                                ),
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Don't have an account?",
                                style: GoogleFonts.lato(
                                  textStyle: AppTextStyle.bodyPrimarySmall,
                                ),
                              ),
                              TextButton(
                                onPressed: () =>
                                    Get.offNamed(RouteName.register),
                                child: Text(
                                  "Sign Up",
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
