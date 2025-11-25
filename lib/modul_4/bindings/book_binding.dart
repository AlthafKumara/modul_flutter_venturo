import 'package:flutter_venturo/modul_4/controllers/book_controller.dart';
import 'package:get/get.dart';


class BookBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(BookController());
  }
}
