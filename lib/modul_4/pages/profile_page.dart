import 'package:flutter/material.dart';
import 'package:flutter_venturo/modul_4/controllers/bottom_nav/bottom_nav_controller.dart';
import 'package:flutter_venturo/modul_4/core/widget/bottom_nav.dart';

import 'package:get/get.dart';

class ProfilePage extends StatelessWidget {
  final nav = Get.put(BottomNavController());
  ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    nav.pages.value = 2;
    return Scaffold(bottomNavigationBar: BottomNav());
  }
}
