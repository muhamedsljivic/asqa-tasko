import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:task_management_app/config/routes/routes.dart';
import 'package:task_management_app/config/theme/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_management_app/controller/login_controller/login_controller.dart';
import 'package:task_management_app/controller/project_controller/project_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  MobileAds.instance.initialize();
  Get.put(ProjectController());
  Get.put(LoginController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowMaterialGrid: false,
      debugShowCheckedModeBanner: false,
      title: 'Tasko',
      theme: lightTheme,
      initialRoute: AppLinks.splashScreen,
      getPages: AppRoutes.pages,
      themeMode: ThemeMode.light,
      defaultTransition: Transition.fadeIn,
    );
  }
}
