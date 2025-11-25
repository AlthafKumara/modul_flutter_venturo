import 'package:flutter/material.dart';
import 'package:flutter_venturo/modul_4/controllers/book_controller.dart';
import 'package:flutter_venturo/modul_4/core/color/app_color.dart';
import 'package:flutter_venturo/modul_4/core/fonts/app_text_style.dart';
import 'package:flutter_venturo/modul_4/core/utils/size_extension.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class ListviewAllBook extends StatelessWidget {
  final controller = Get.find<BookController>();
  ListviewAllBook({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) {
        return Center(child: CircularProgressIndicator());
      }
      if (controller.allbooks.isEmpty) {
        return Center(
          child: Text(
            'No books found',
            style: GoogleFonts.lato(textStyle: AppTextStyle.bodyPrimaryBold),
          ),
        );
      }

      return GridView.builder(
        shrinkWrap: true,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 40.w,
          mainAxisSpacing: 40.h,
          childAspectRatio: 1.03,
        ),
        scrollDirection: Axis.vertical,
        itemCount: controller.allbooks.length,
        itemBuilder: (context, index) {
          final book = controller.allbooks[index];
          return Container(
            decoration: BoxDecoration(
              color: AppColor.secondary,
              borderRadius: BorderRadius.circular(15.r),
            ),
            padding: EdgeInsets.all(30.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  book.title,
                  style: GoogleFonts.lato(
                    textStyle: AppTextStyle.bodyPrimaryBold,
                  ),
                ),
                SizedBox(height: 43.h),
                Text(
                  book.description,
                  style: GoogleFonts.lato(
                    textStyle: AppTextStyle.bodyPrimaryVerySmall,
                  ),
                  maxLines: 4,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 43.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          book.genre,
                          style: GoogleFonts.lato(
                            textStyle: AppTextStyle.bodyPrimaryVerySmall,
                          ),
                        ),
                        Text(
                          "by : ${book.writer}",
                          style: GoogleFonts.lato(
                            textStyle: AppTextStyle.bodyPrimaryVerySmall,
                          ),
                        ),
                      ],
                    ),
                    GestureDetector(
                      onTap: () {},
                      child: Text(
                        "Details",
                        style: GoogleFonts.lato(
                          textStyle: AppTextStyle.bodyPrimaryVerySmall,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      );
    });
  }
}
