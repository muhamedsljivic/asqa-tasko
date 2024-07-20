import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:task_management_app/view/screens/user/login/login.dart';

class SignUpController extends GetxController {
  var nameController = TextEditingController();
  var lastNameController = TextEditingController();
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  var confirmPasswordController = TextEditingController();
  var isLoading = false.obs;

  final ValueNotifier<bool> isPasswordVisible = ValueNotifier<bool>(false);
  final ValueNotifier<bool> isConfirmPasswordVisible =
      ValueNotifier<bool>(false);

  bool? haveTermsAccepted = false;

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible.value = !isConfirmPasswordVisible.value;
  }

  void termsHasBeenAccepted() {
    haveTermsAccepted = !haveTermsAccepted!;
    update();
  }

  Future<void> register() async {
    if (!haveTermsAccepted!) {
      Get.snackbar('Error', 'You must accept the terms and conditions');
      return;
    }

    isLoading.value = true;

    final response = await http.post(
      Uri.parse('https://app.asqa-tasko.com/api/register'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode(<String, String>{
        'name': nameController.text,
        'last_name': lastNameController.text,
        'email': emailController.text,
        'password': passwordController.text,
        'password_confirmation': confirmPasswordController.text,
      }),
    );

    if (response.statusCode == 201) {
      Get.snackbar('Success', 'User registered successfully');
      Get.offAll(() => Login());
    } else {
      final responseData = json.decode(response.body);
      Get.snackbar('Error', responseData['errors'].toString());
    }

    isLoading.value = false;
  }
}
