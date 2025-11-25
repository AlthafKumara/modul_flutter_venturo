import 'package:flutter_venturo/modul_4/routes/route_name.dart';
import 'package:get/get.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    Future.delayed(
      const Duration(seconds: 5),
    ).then((value) => Get.offNamed(RouteName.login));
  }
}
