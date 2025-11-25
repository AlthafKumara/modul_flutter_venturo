import 'package:flutter/material.dart';
import 'package:flutter_venturo/modul_4/core/widget/dialog.dart';
import 'package:flutter_venturo/modul_4/routes/route_name.dart';
import 'package:flutter_venturo/modul_4/services/auth_services.dart';
import 'package:get/get.dart';

class RegisterController extends GetxController {
  final emailcontroller = TextEditingController();
  final passwordcontroller = TextEditingController();
  final usernamecontroller = TextEditingController();
  final AuthServices authServices = AuthServices();

  var email = ''.obs;
  var password = ''.obs;
  var username = ''.obs;
  var isLoading = false.obs;

  void submit() async {
    final email = emailcontroller.text.trim();
    final password = passwordcontroller.text.trim();
    final username = usernamecontroller.text.trim();

    if (email.isEmpty || password.isEmpty || username.isEmpty) {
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
      await authServices.register(username, email, password);
      isLoading.value = false;

      emailcontroller.clear();
      passwordcontroller.clear();
      usernamecontroller.clear();

      showSnack(
        "Success",
        "Registration successful!, please login again",
        Colors.green,
      );

      await Future.delayed(Duration(seconds: 2), () {
        Get.offNamed(RouteName.login);
      });
    } catch (e) {
      isLoading.value = false;
      showSnack("Error", "Invalid Data", Colors.red);
    }
  }

  @override
  void onInit() {
    emailcontroller.addListener(() {
      email.value = emailcontroller.text;
    });

    passwordcontroller.addListener(() {
      password.value = passwordcontroller.text;
    });

    usernamecontroller.addListener(() {
      username.value = usernamecontroller.text;
    });
    super.onInit();
  }

  @override
  void onClose() {
    emailcontroller.dispose();
    passwordcontroller.dispose();
    usernamecontroller.dispose();
    super.onClose();
  }
}
