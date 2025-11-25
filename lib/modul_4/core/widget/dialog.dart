import 'package:flutter/material.dart';
import 'package:get/get.dart';

void showSnack(String title, String message, Color bg) {
  Get.defaultDialog(
    title: title,
    middleText: message,
    backgroundColor: bg,
    titleStyle: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
    middleTextStyle: TextStyle(color: Colors.white),
    radius: 8,
    barrierDismissible: true,
  );

  Future.delayed(Duration(seconds: 2), () {
    if (Get.isDialogOpen == true) Get.back();
  });
}
