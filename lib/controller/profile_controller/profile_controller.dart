import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:task_management_app/view/screens/bottom_nav_bar/bottom_nav_bar.dart';

class ProfileController extends GetxController {
  var nameController = TextEditingController();
  var lastNameController = TextEditingController();
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  var isLoading = false.obs;
  var userCredits = 0.0.obs;
  var id = 0.obs;

  @override
  void onInit() {
    super.onInit();
    fetchUserProfile();
  }

  Future<void> fetchUserProfile() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');
    String? userId = prefs.getString('user_id');

    if (token != null && userId != null) {
      final response = await http.get(
        Uri.parse('https://app.asqa-tasko.com/api/v1/users/$userId'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final responseData = json.decode(response.body);

        nameController.text = responseData['data']['name'];
        lastNameController.text = responseData['data']['last_name'];
        emailController.text = responseData['data']['email'];
        id.value = responseData['data']['id'];
        userCredits.value = (responseData['data']['credit'] as num).toDouble();
      } else {
        Get.snackbar('Error', 'Failed to fetch user info');
      }
    } else {
      print('Token or userId is null');
    }
  }

  Future<void> addCredits(double credits) async {
    try {
      isLoading.value = true;

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');

      if (token != null) {
        final response = await http.patch(
          Uri.parse(
              'https://app.asqa-tasko.com/api/v1/users/${id.value}/credit'),
          headers: {
            "Accept": "application/json",
            'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
          body: json.encode({
            "credit": credits,
          }),
        );

        if (response.statusCode == 200) {
          final responseData = json.decode(response.body);
          userCredits.value =
              (responseData['data']['credit'] as num).toDouble();
          Get.snackbar('Success', 'Credits added successfully');
        } else {
          Get.snackbar('Error', 'Failed to add credits');
        }
      } else {
        print('Token is null');
      }
    } catch (error) {
      Get.snackbar('Error', 'Error adding credits: $error');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateUserProfile() async {
    isLoading.value = true;

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');
    String? userId = prefs.getString('user_id');

    if (token != null && userId != null) {
      final response = await http.put(
        Uri.parse('https://app.asqa-tasko.com/api/v1/profile'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(<String, String>{
          'name': nameController.text,
          'last_name': lastNameController.text,
          'email': emailController.text,
          if (passwordController.text.isNotEmpty)
            'password': passwordController.text,
        }),
      );

      if (response.statusCode == 200) {
        Get.snackbar('Success', 'Profile updated successfully');
        fetchUserProfile();
        Get.off(() => BottomNavBar());
      } else {
        Get.snackbar('Error', 'Failed to update profile');
      }
    }

    isLoading.value = false;
  }

  // New method to refresh user credits
  Future<void> refreshUserCredits() async {
    await fetchUserProfile(); // Re-fetch the user profile to update credits
  }
}
