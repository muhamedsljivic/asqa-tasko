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

        // Print the entire response data
        // print('Response Data: $responseData');

        nameController.text = responseData['data']['name'];
        lastNameController.text = responseData['data']['last_name'];
        emailController.text = responseData['data']['email'];
        print("User id ${responseData['data']['id']}");
        id.value = responseData['data']['id'];

        // Pretvorba u double ako je potrebno
        print("KREDITI ${responseData['data']}");
        userCredits.value = (responseData['data']['credit'] as num).toDouble();

        // Print specific values
        print('Name: ${responseData['data']['name']}');
        print('Last Name: ${responseData['data']['last_name']}');
        print('Email: ${responseData['data']['email']}');
        print('Credits: ${responseData['data']['credit']}');
      } else {
        Get.snackbar('Error', 'Failed to fetch user info');
        print('Failed to fetch user info. Status code: ${response.statusCode}');
        print('Response body: ${response.body}');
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
          // Assuming the response contains the updated credit value
          final responseData = json.decode(response.body);
          userCredits.value =
              (responseData['data']['credit'] as num).toDouble();
          Get.snackbar('Success', 'Credits added successfully');
        } else {
          Get.snackbar('Error', 'Failed to add credits');
          print('Failed to add credits. Status code: ${response.statusCode}');
          print('Response body: ${response.body}');
        }
      } else {
        print('Token is null');
      }
    } catch (error) {
      print('Error adding credits: $error');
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
        Get.off(() => BottomNavBar());
      } else {
        Get.snackbar('Error', 'Failed to update profile');
      }
    }

    isLoading.value = false;
  }
}
