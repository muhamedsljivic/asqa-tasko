import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:task_management_app/controller/chat_controller/chat_head_controller.dart';
import 'package:task_management_app/controller/project_controller/project_controller.dart';
import 'package:task_management_app/view/screens/bottom_nav_bar/bottom_nav_bar.dart';
import 'package:task_management_app/view/screens/profile/e_profile.dart';
import 'package:task_management_app/view/screens/user/login/login.dart';

class LoginController extends GetxController {
  final ProjectController projectController = Get.find<ProjectController>();

  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  var isLoading = false.obs;
  var userName = ''.obs;
  var emailVerified = false.obs;
  var userId = 0.obs;
  var userCredits = 0.0.obs;
  var lastName = ''.obs;
  var email = ''.obs;
  var isSendingLink = false.obs;
  var canResendLinkIn = 0.obs;
  var isLoadingSendReset = false.obs;
  var profilePictureUrl = ''.obs;
  var profilePicturePath = ''.obs;
  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    // Check if token exists on startup
    checkLoginStatus();
  }

  void checkLoginStatus() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    if (token != null) {
      Get.find<ChatHeadController>().token = token;
      String userId = prefs.getString('user_id') ?? '';
      await getUserInfo(token, int.parse(userId));

      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (emailVerified.value) {
          Get.offAll(() => BottomNavBar());
        } else {
          Get.offAll(() => EProfile());
        }
      });
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Get.offAll(() => Login());
      });
    }
  }

  Future<void> login() async {
    isLoading.value = true;

    final response = await http.post(
      Uri.parse('https://app.asqa-tasko.com/api/login'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode(<String, String>{
        'email': emailController.text,
        'password': passwordController.text,
      }),
    );

    if (response.statusCode == 200) {
      final responseData = json.decode(response.body);
      final token = responseData['token'];
      final userId = responseData['user_id'];

      print('Bearer Token: $token');
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', token);
      await prefs.setString('user_id', userId.toString());

      await getUserInfo(token, userId);

      await projectController.fetchProjects();
      final ChatHeadController chatHeadController =
          Get.find<ChatHeadController>();
      await chatHeadController.fetchUsers();

      if (emailVerified.value) {
        Get.off(() => BottomNavBar());
      } else {
        Get.off(() => EProfile());
      }
    } else {
      Get.snackbar('Error', 'Login failed');
    }

    isLoading.value = false;
  }

  void startResendCountdown() {
    canResendLinkIn.value = 60;
    isSendingLink.value = true;

    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (canResendLinkIn.value > 0) {
        canResendLinkIn.value--;
      } else {
        isSendingLink.value = false;
        _timer?.cancel();
      }
    });
  }

  Future<void> resendVerificationLink() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    final response = await http.post(
      Uri.parse('https://app.asqa-tasko.com/api/email/resend-verification'),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      startResendCountdown(); // Start countdown only after a successful response
    } else {
      Get.snackbar('Error', 'Failed to send verification link');
    }
  }

  Future<void> logout() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
    await prefs.remove('user_id');
    userName.value = '';
    lastName.value = '';
    email.value = '';
    userCredits.value = 0.0;

    // Navigate back to the login screen and remove all other routes
    Get.offAll(() => Login());
  }

  Future<void> getUserInfo(String token, int userId) async {
    final response = await http.get(
      Uri.parse('https://app.asqa-tasko.com/api/v1/users/$userId'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      final responseData = json.decode(response.body);
      userName.value = responseData['data']['name'];
      lastName.value = responseData['data']['last_name'];
      email.value = responseData['data']['email'];
      userCredits.value = responseData['data']['credit'].toDouble();
      emailVerified.value = responseData['data']['email_verified_at'] != null;
      profilePictureUrl.value = responseData['data']['profile_picture'] != null
          ? 'https://app.asqa-tasko.com/${responseData['data']['profile_picture']}'
          : '';
    } else {
      Get.snackbar('Error', 'Failed to fetch user info');
    }
  }

  Future<bool> sendResetLink() async {
    isLoadingSendReset.value = true;
    final response = await http.post(
      Uri.parse('https://app.asqa-tasko.com/api/password/email'),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode(<String, String>{
        'email': emailController.text,
      }),
    );

    await Future.delayed(Duration(seconds: 2));
    if (response.statusCode == 200) {
      startResendCountdown();
    }
    isLoadingSendReset.value = false;
    return response.statusCode == 200;
  }
}
