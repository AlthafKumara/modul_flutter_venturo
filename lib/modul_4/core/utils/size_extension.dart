import 'package:get/get.dart';

extension SizeExtension on num {
  // Width responsive
  double get w => Get.width * (this / 1080);

  // Height responsive
  double get h => Get.height * (this / 2340);

  // Font size responsive
  double get sp => Get.width * (this / 1080);

  // Radius responsive
  double get r => Get.width * (this / 1080);
}
