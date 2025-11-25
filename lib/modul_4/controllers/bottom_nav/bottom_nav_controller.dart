import 'package:flutter_venturo/modul_4/routes/route_name.dart';
import 'package:get/get.dart';

class BottomNavController extends GetxController {
  var pages = 0.obs;

  void changePage(int index) {
    pages.value = index;

    switch (index) {
      case 0:
        Get.offAllNamed(RouteName.home);
        break;
      case 1:
        Get.offAllNamed(RouteName.book);
        break;
      case 2:
        Get.offAllNamed(RouteName.profile);
        break;
    }
  }
}
