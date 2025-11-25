import 'package:flutter_venturo/modul_4/controllers/book_controller.dart';
import 'package:flutter_venturo/modul_4/controllers/home/home_controller.dart';
import 'package:get/get.dart';


class AddBookBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(HomeController());
    Get.put(BookController());
  }
}
