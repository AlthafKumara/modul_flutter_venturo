// ------------------------------------MODUL 3------------------------------------
// -------------------------------------------------------------------------------

// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_venturo/modul_3/counter_page.dart';
// import 'package:flutter_venturo/modul_3/lifecycle.dart';
// import 'package:flutter_venturo/modul_3/nested_layout.dart';
// import 'package:flutter_venturo/modul_3/product_page.dart';
// import 'package:flutter_venturo/modul_3/profile_page.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     return ScreenUtilInit(
//       designSize: const Size(360, 690),

//       child: MaterialApp(
//         debugShowCheckedModeBanner: false,
//         initialRoute: '/nested',
//         routes: {
//           '/counter': (context) => CounterPage(),
//           '/lifecycle': (context) => Lifecycle(),
//           '/nested': (context) => NestedLayout(),
//           '/profile': (context) => ProfilePage(),
//           '/product': (context) => ProductPage(),
//         },
//       ),
//     );
//   }
// }

// ------------------------------------MODUL 4------------------------------------
// -------------------------------------------------------------------------------

import 'package:flutter/material.dart';
import 'package:flutter_venturo/modul_4/bindings/splash_binding.dart';
import 'package:flutter_venturo/modul_4/models/user_model.dart';
import 'package:flutter_venturo/modul_4/routes/route_name.dart';
import 'package:flutter_venturo/modul_4/routes/route_page.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:get/get.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // INTEGRASI HIVE
  await Hive.initFlutter();
  Hive.registerAdapter(UserModelAdapter());
  await Hive.openBox<UserModel>("user");

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: RouteName.splashScreen,
      initialBinding: SplashBinding(),
      getPages: RoutePage.pages,
    );
  }
}
