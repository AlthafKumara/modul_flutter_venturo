import 'package:flutter/material.dart';
import 'package:flutter_venturo/modul_4/controllers/book_controller.dart';
import 'package:flutter_venturo/modul_4/core/color/app_color.dart';
import 'package:flutter_venturo/modul_4/core/fonts/app_text_style.dart';
import 'package:flutter_venturo/modul_4/core/utils/size_extension.dart';
import 'package:flutter_venturo/modul_4/core/widget/button.dart';
import 'package:flutter_venturo/modul_4/core/widget/textfield.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class AddFormBook extends StatelessWidget {
  AddFormBook({super.key});

  final controller = Get.find<BookController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size(double.infinity, 200.h),
        child: Container(
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(color: AppColor.primary, width: 2.w),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.only(top: 100.h, left: 98.w, right: 98.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Add Book",
                  style: GoogleFonts.lato(
                    textStyle: AppTextStyle.headerPrimary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),

      body: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: 71.w, vertical: 90.h),
        child: ListView(
          children: [
            CustomTextField(
              label: "Title",
              hintText: "Enter book title",
              controller: controller.titlecontroller,
              enabled: true,
              onChanged: (_) {},
            ),
            SizedBox(height: 40.h),
            CustomTextField(
              label: "Description",
              hintText: "Enter book description",
              maxLines: 5,
              controller: controller.descriptioncontroller,
              enabled: true,
              onChanged: (_) {},
            ),
            SizedBox(height: 40.h),
            CustomTextField(
              label: "Genre",
              hintText: "Enter the book genre",
              controller: controller.genrecontroller,
              enabled: true,
              onChanged: (_) {},
            ),
            SizedBox(height: 40.h),
            CustomTextField(
              label: "Writer",
              hintText: "Enter the book writer",
              controller: controller.writercontroller,
              enabled: true,
              onChanged: (_) {},
            ),
            SizedBox(height: 200.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: CustomButton(
                    onPressed: controller.postBook,
                    label: "Submit",
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
