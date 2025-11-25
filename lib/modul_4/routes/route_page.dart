import 'package:flutter_venturo/modul_3/profile_page.dart';
import 'package:flutter_venturo/modul_4/bindings/add_book_binding.dart';
import 'package:flutter_venturo/modul_4/bindings/book_binding.dart';
import 'package:flutter_venturo/modul_4/bindings/home_binding.dart';
import 'package:flutter_venturo/modul_4/bindings/login_binding.dart';
import 'package:flutter_venturo/modul_4/bindings/register_binding.dart';
import 'package:flutter_venturo/modul_4/pages/add_form_book.dart';
import 'package:flutter_venturo/modul_4/pages/book_page.dart';
import 'package:flutter_venturo/modul_4/pages/home_page.dart';
import 'package:flutter_venturo/modul_4/pages/login_page.dart';
import 'package:flutter_venturo/modul_4/pages/register_page.dart';
import 'package:flutter_venturo/modul_4/pages/splash_screen.dart';
import 'package:flutter_venturo/modul_4/pages/update_form_book.dart';
import 'package:get/get.dart';

import '../routes/route_name.dart';

class RoutePage {
  static final pages = [
    GetPage(name: RouteName.splashScreen, page: () => SplashScreen()),
    GetPage(
      name: RouteName.login,
      page: () => LoginPage(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: RouteName.register,
      page: () => RegisterPage(),
      binding: RegisterBinding(),
    ),
    GetPage(
      name: RouteName.home,
      page: () => HomePage(),
      binding: HomeBinding(),
    ),

    GetPage(
      name: RouteName.book,
      page: () => BookPage(),
      binding: BookBinding(),
    ),
    GetPage(
      name: RouteName.profile,
      page: () => ProfilePage(),
      binding: RegisterBinding(),
    ),

    GetPage(
      name: RouteName.addbook,
      page: () => AddFormBook(),
      binding: AddBookBinding(),
    ),

    GetPage(
      name: RouteName.updatebook,
      page: () => UpdateFormBook(),
      binding: AddBookBinding(),
    ),
  ];
}
