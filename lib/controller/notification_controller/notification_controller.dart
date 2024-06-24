import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:task_management_app/model/notification_model/notification_model.dart';

class NotificationController extends GetxController {
  var notifications = <NotificationModel>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchNotifications();
  }

  Future<void> fetchNotifications() async {
    isLoading.value = true;
    print('Početak dohvaćanja notifikacija');

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    if (token != null) {
      final response = await http.get(
        Uri.parse('https://app.asqa-tasko.com/api/v1/notifications'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      print('Status kod: ${response.statusCode}');
      if (response.statusCode == 200) {
        final List<dynamic> responseData = json.decode(response.body);
        print(notifications);
        notifications.value = responseData
            .map((json) => NotificationModel.fromJson(json))
            .toList();
        print('Notifikacije uspješno dohvaćene: $responseData');
      } else {
        Get.snackbar('Greška', 'Neuspješno dohvaćanje notifikacija');
        print(
            'Neuspješno dohvaćanje notifikacija. Status kod: ${response.statusCode}');
        print('Tijelo odgovora: ${response.body}');
      }
    } else {
      Get.snackbar('Greška', 'Token nedostaje');
      print('Token nedostaje');
    }

    isLoading.value = false;
    print('Kraj dohvaćanja notifikacija');
  }

  Future<void> markAsRead(int notificationId) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');
    String url =
        'https://app.asqa-tasko.com/api/v1/notifications/$notificationId/read';

    print('URL: $url');
    if (token != null) {
      final response = await http.put(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      print('Status kod: ${response.statusCode}');
      if (response.statusCode == 200) {
        notifications
            .removeWhere((notification) => notification.id == notificationId);
        print('Notifikacija označena kao pročitana: $notificationId');
      } else {
        Get.snackbar('Greška', 'Neuspješno označavanje notifikacije');
        print(
            'Neuspješno označavanje notifikacije. Status kod: ${response.statusCode}');
        print('Tijelo odgovora: ${response.body}');
      }
    } else {
      Get.snackbar('Greška', 'Token nedostaje');
      print('Token nedostaje');
    }
  }

  Future<void> acceptRequest(int notificationId) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');
    String url =
        'https://app.asqa-tasko.com/api/connections/accept/$notificationId';

    print('URL: $url');
    if (token != null) {
      final response = await http.post(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      print('Status kod: ${response.statusCode}');
      if (response.statusCode == 200) {
        notifications
            .removeWhere((notification) => notification.id == notificationId);
        print('Zahtjev za konekciju prihvaćen: $notificationId');
      } else {
        Get.snackbar('Greška', 'Neuspješno prihvatanje zahtjeva za konekciju');
        print(
            'Neuspješno prihvatanje zahtjeva za konekciju. Status kod: ${response.statusCode}');
        print('Tijelo odgovora: ${response.body}');
      }
    } else {
      Get.snackbar('Greška', 'Token nedostaje');
      print('Token nedostaje');
    }
  }

  Future<void> declineRequest(int notificationId) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');
    String url =
        'https://app.asqa-tasko.com/api/connections/decline/$notificationId';

    print('URL: $url');
    if (token != null) {
      final response = await http.post(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      print('Status kod: ${response.statusCode}');
      if (response.statusCode == 200) {
        notifications
            .removeWhere((notification) => notification.id == notificationId);
        print('Zahtjev za konekciju odbijen: $notificationId');
      } else {
        Get.snackbar('Greška', 'Neuspješno odbijanje zahtjeva za konekciju');
        print(
            'Neuspješno odbijanje zahtjeva za konekciju. Status kod: ${response.statusCode}');
        print('Tijelo odgovora: ${response.body}');
      }
    } else {
      Get.snackbar('Greška', 'Token nedostaje');
      print('Token nedostaje');
    }
  }
}
