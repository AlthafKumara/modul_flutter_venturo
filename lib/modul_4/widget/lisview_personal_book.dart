import 'package:flutter/material.dart';
import 'package:flutter_venturo/modul_4/controllers/book_controller.dart';
import 'package:flutter_venturo/modul_4/core/color/app_color.dart';
import 'package:flutter_venturo/modul_4/core/fonts/app_text_style.dart';
import 'package:flutter_venturo/modul_4/core/utils/size_extension.dart';
import 'package:flutter_venturo/modul_4/routes/route_name.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';


class LisviewPersonalBook extends StatelessWidget {
  final controller = Get.find<BookController>();
  LisviewPersonalBook({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) {
        return Center(child: CircularProgressIndicator());
      }
      if (controller.userbooks.isEmpty) {
        return Center(
          child: Text(
            'No books found',
            style: GoogleFonts.lato(textStyle: AppTextStyle.bodyPrimaryBold),
          ),
        );
      }

      return SizedBox(
        height: 320.h,
        child: ListView.builder(
          shrinkWrap: true,
          scrollDirection: Axis.horizontal,
          itemCount: controller.userbooks.length,
          itemBuilder: (context, index) {
            final book = controller.userbooks[index];
            return Container(
              margin: EdgeInsets.only(right: 70.w),
              width: 450.w,
              height: 436.h,
              decoration: BoxDecoration(
                color: AppColor.primary,
                borderRadius: BorderRadius.circular(15.r),
              ),
              padding: EdgeInsets.all(30.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    book.title,
                    style: GoogleFonts.lato(
                      textStyle: AppTextStyle.headerWhite2,
                    ),
                  ),
                  SizedBox(height: 43.h),
                  Text(
                    book.description,
                    style: GoogleFonts.lato(
                      textStyle: AppTextStyle.bodyWhiteMedium,
                    ),
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 43.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        book.writer,
                        style: GoogleFonts.lato(
                          textStyle: AppTextStyle.bodyWhiteMedium,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Get.toNamed(RouteName.updatebook, arguments: book);
                        },
                        child: Text(
                          "Edit",
                          style: GoogleFonts.lato(
                            textStyle: AppTextStyle.bodyWhiteMedium,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      );
    });
  }
}
