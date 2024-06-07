import 'dart:async';
import 'package:task_management_app/config/routes/routes.dart';
import 'package:get/get.dart';

class SplashScreenController extends GetxController {
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    Timer(
      (const Duration(seconds: 3)),
      () => Get.offAllNamed(AppLinks.getStarted),
    );
  }
}
