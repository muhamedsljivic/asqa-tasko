import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:task_management_app/config/routes/routes.dart';
import 'package:task_management_app/config/theme/light_theme.dart';
import 'package:get/get.dart';
import 'package:task_management_app/controller/chat_controller/chat_head_controller.dart';
import 'package:task_management_app/controller/login_controller/login_controller.dart';
import 'package:task_management_app/controller/profile_controller/profile_controller.dart';
import 'package:task_management_app/controller/project_controller/project_controller.dart';
import 'package:task_management_app/controller/notification_controller/notification_controller.dart';
import 'package:uni_links/uni_links.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (Platform.isAndroid || Platform.isIOS) {
    MobileAds.instance.initialize();
  }

  // Initializing controllers
  Get.put(ChatHeadController());
  Get.put(ProjectController());
  Get.put(LoginController());
  Get.put(ProfileController());
  Get.put(NotificationController());

  SharedPreferences prefs = await SharedPreferences.getInstance();

  bool isFirstRun = prefs.getBool('isFirstRun') ?? true;
  if (isFirstRun) {
    await prefs.remove('token');
    await prefs.setBool('isFirstRun', false);
  }

  String? token = prefs.getString('token');
  print("Token $token");

  runApp(MyApp(token: token));
}

class MyApp extends StatefulWidget {
  final String? token;

  MyApp({required this.token});

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  StreamSubscription? _sub;

  @override
  void initState() {
    super.initState();
    initUniLinks();
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }

  Future<void> initUniLinks() async {
    _sub = uriLinkStream.listen((Uri? uri) {
      if (uri != null) {
        if (uri.scheme == 'myapp' && uri.host == 'login') {
          // Handle the deep link here, e.g., navigate to the login screen
          Get.toNamed(
              AppLinks.login); // Replace AppLinks.login with your login route
        }
      }
    }, onError: (Object err) {
      // Handle error by showing an alert to the user
    });
  }

  @override
  Widget build(BuildContext context) {
    final loginController = Get.find<LoginController>();

    return GetMaterialApp(
      debugShowMaterialGrid: false,
      debugShowCheckedModeBanner: false,
      title: 'Tasko',
      theme: lightTheme,
      initialRoute: widget.token != null
          ? loginController.emailVerified.value
              ? AppLinks.bottomNavBar
              : AppLinks.eProfile
          : AppLinks.splashScreen,
      getPages: AppRoutes.pages,
      themeMode: ThemeMode.light,
      defaultTransition: Transition.fadeIn,
    );
  }
}
