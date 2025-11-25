import 'package:flutter_venturo/modul_4/controllers/splash_controller.dart';
import 'package:get/get.dart';


class SplashBinding implements Bindings {
  @override
  void dependencies() {
    Get.put(SplashController());
  }
}
