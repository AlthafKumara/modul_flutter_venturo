import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_venturo/modul_4/core/widget/dialog.dart';
import 'package:flutter_venturo/modul_4/routes/route_name.dart';
import 'package:flutter_venturo/modul_4/services/auth_services.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  final emailcontroller = TextEditingController();
  final passwordcontroller = TextEditingController();
  final AuthServices authServices = AuthServices();

  var email = ''.obs;
  var password = ''.obs;
  var isObsecure = true.obs;
  var isLoading = false.obs;

  void obsecure() {
    isObsecure.value = !isObsecure.value;
  }

  void submit() async {
    final email = emailcontroller.text.trim();
    final password = passwordcontroller.text.trim();

    if (email.isEmpty || password.isEmpty) {
      showSnack("Error", "Please fill the fields", Colors.red);
      return;
    } else if (!GetUtils.isEmail(email)) {
      showSnack("Error", "Enter the valid email", Colors.red);
      return;
    } else if (password.length < 8) {
      showSnack(
        "Error",
        "Enter the password more than 8 characters",
        Colors.red,
      );
      return;
    }

    isLoading.value = true;
    try {
      await authServices.login(email, password);
      isLoading.value = false;

      Get.offAllNamed(RouteName.home);

      showSnack("Success", "Login successful!", Colors.green);
    } catch (e) {
      isLoading.value = false;
      showSnack("Error", "Invalid Data : $e", Colors.red);
      print(e);
    }
  }

  @override
  void onInit() {
    super.onInit();

    emailcontroller.addListener(() {
      email.value = emailcontroller.text;
    });
    passwordcontroller.addListener(() {
      password.value = passwordcontroller.text;
    });
  }

  @override
  void onClose() {
    emailcontroller.dispose();
    passwordcontroller.dispose();

    super.onClose();
  }
}
