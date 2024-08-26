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

    try {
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
      print(response.statusCode);
      if (response.statusCode == 201) {
        Get.snackbar('Success', 'User registered successfully');
        Get.offAll(() => Login());
      } else {
        // Log response body to debug the issue
        print('Response status: ${response.statusCode}');
        print('Response body: ${response.body}');
        final responseBody = jsonDecode(response.body);
        if (responseBody['errors']['email'][0] ==
            'The email has already been taken.') {
          Get.snackbar('Error', 'Email is already taken');
        } else {
          Get.snackbar('Error', 'Registration failed');
        }
      }
    } catch (e) {
      print('Error: $e');
      Get.snackbar('Error', 'An unexpected error occurred');
    } finally {
      isLoading.value = false;
    }
  }
}
