import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:task_management_app/controller/login_controller/login_controller.dart';
import 'package:task_management_app/view/screens/bottom_nav_bar/bottom_nav_bar.dart';
import 'package:image_picker/image_picker.dart';

class ProfileController extends GetxController {
  var nameController = TextEditingController().obs;
  var lastNameController = TextEditingController().obs;
  var emailController = TextEditingController().obs;
  var passwordController = TextEditingController();
  var isLoading = false.obs;
  var userCredits = 0.0.obs;
  var id = 0.obs;
  var profilePicturePath = ''.obs;
  var profilePictureUrl = ''.obs;
  var tempProfilePicturePath = ''.obs; // Temporary path for picked photo

  final loginController = Get.find<LoginController>();
  @override
  void onInit() {
    super.onInit();
    fetchUserProfile();
    profilePictureUrl.value = loginController.profilePictureUrl.value;
    if (profilePicturePath.value.isEmpty &&
        profilePictureUrl.value.isNotEmpty) {
      profilePicturePath.value = profilePictureUrl.value;
    }
  }

  Future<void> fetchUserProfile() async {
    try {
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

          nameController.value.text = responseData['data']['name'];
          lastNameController.value.text = responseData['data']['last_name'];
          emailController.value.text = responseData['data']['email'];
          profilePicturePath.value =
              responseData['data']['profile_picture'] ?? '';
          id.value = responseData['data']['id'];
          userCredits.value =
              (responseData['data']['credit'] as num).toDouble();
        } else {
          Get.snackbar('Error', 'Failed to fetch user info');
        }
      } else {
        print('Token or userId is null');
      }
    } catch (error) {
      Get.snackbar('Error', 'Failed to fetch user profile: $error');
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
    try {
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
            'name': nameController.value.text,
            'last_name': lastNameController.value.text,
            'email': emailController.value.text,
            if (passwordController.text.isNotEmpty)
              'password': passwordController.text,
          }),
        );

        if (response.statusCode == 200) {
          Get.snackbar('Success', 'Profile updated successfully');
          await fetchUserProfile(); // Refresh user data after update
          await loginController.getUserInfo(
              token, id.value); // Update LoginController
          Get.off(() => BottomNavBar());
        } else {
          Get.snackbar('Error', 'Failed to update profile');
        }
      } else {
        Get.snackbar('Error', 'Token or User ID is missing');
      }
    } catch (error) {
      Get.snackbar('Error', 'Error updating profile: $error');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateProfilePicture(File imageFile) async {
    try {
      isLoading.value = true;

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');
      String? userId = prefs.getString('user_id');

      if (token != null && userId != null) {
        var request = http.MultipartRequest(
          'POST',
          Uri.parse(
              'https://app.asqa-tasko.com/api/v1/users/$userId/profile-picture'),
        );
        request.headers['Authorization'] = 'Bearer $token';

        request.files.add(await http.MultipartFile.fromPath(
          'profile_picture',
          imageFile.path,
        ));

        var response = await request.send();

        if (response.statusCode == 200) {
          Get.snackbar('Success', 'Profile picture updated successfully');
          await fetchUserProfile(); // Refresh user profile to get new picture URL
        } else {
          final responseBody = await response.stream.bytesToString();
          Get.snackbar(
              'Error', 'Failed to update profile picture: $responseBody');
        }
      } else {
        Get.snackbar('Error', 'Token or User ID is missing');
      }
    } catch (e) {
      Get.snackbar('Error', 'An error occurred: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> pickImage() async {
    try {
      final pickedFile =
          await ImagePicker().pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        // profilePicturePath.value = pickedFile.path;
        tempProfilePicturePath.value = pickedFile.path;
        // await updateProfilePicture(File(pickedFile.path));
      }
    } catch (e) {
      Get.snackbar('Error', 'An error occurred while picking the image: $e');
    }
  }

  Future<void> refreshUserCredits() async {
    await fetchUserProfile();
  }
}
