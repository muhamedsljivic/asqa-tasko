import 'dart:io'; // Dodano za prepoznavanje platforme
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:task_management_app/config/routes/routes.dart';
import 'package:task_management_app/config/theme/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_management_app/controller/chat_controller/chat_head_controller.dart';
import 'package:task_management_app/controller/login_controller/login_controller.dart';
import 'package:task_management_app/controller/project_controller/project_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inicijalizacija oglasa samo za mobilne platforme
  if (Platform.isAndroid || Platform.isIOS) {
    MobileAds.instance.initialize();
  }

  Get.put(ChatHeadController());
  Get.put(ProjectController());
  Get.put(LoginController());

  SharedPreferences prefs = await SharedPreferences.getInstance();
  String? token = prefs.getString('token');

  runApp(GetMaterialApp(
    debugShowMaterialGrid: false,
    debugShowCheckedModeBanner: false,
    title: 'Tasko',
    theme: lightTheme,
    initialRoute: token != null ? AppLinks.bottomNavBar : AppLinks.login,
    getPages: AppRoutes.pages,
    themeMode: ThemeMode.light,
    defaultTransition: Transition.fadeIn,
  ));
}
