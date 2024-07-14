import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:task_management_app/model/notification_model/notification_model.dart';
import 'package:audioplayers/audioplayers.dart';
import 'dart:async';

class NotificationController extends GetxController {
  var notifications = <NotificationModel>[].obs;
  var isLoading = false.obs;
  var hasUnreadNotifications = false.obs;
  Timer? _timer;
  final AudioPlayer audioPlayer = AudioPlayer();
  List<int> previousNotificationIds = [];

  @override
  void onInit() {
    super.onInit();
    fetchNotifications();
    _startTimer();
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }

  void _startTimer() {
    _timer = Timer.periodic(Duration(seconds: 30), (timer) {
      fetchNotifications();
    });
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
        final responseData = json.decode(response.body);
        print('Response Data: $responseData');
        if (responseData is List) {
          List<NotificationModel> newNotifications = responseData
              .map((json) => NotificationModel.fromJson(json))
              .toList();
          
          bool hasNewNotifications = checkForNewNotifications(newNotifications);
          
          notifications.value = newNotifications;
          print('Notifikacije uspješno dohvaćene: ${notifications.length}');
          
          if (hasNewNotifications) {
            playNotificationSound();
          }
          
          checkForUnreadNotifications();
        } else if (responseData is Map && responseData.containsKey('message')) {
          print('No unread notifications: ${responseData['message']}');
          notifications.clear();
        } else {
          print('Unexpected response format: $responseData');
        }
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

  bool checkForNewNotifications(List<NotificationModel> newNotifications) {
    List<int> newNotificationIds = newNotifications.map((e) => e.id).toList();
    bool hasNew = false;

    for (int id in newNotificationIds) {
      if (!previousNotificationIds.contains(id)) {
        hasNew = true;
        break;
      }
    }

    previousNotificationIds = newNotificationIds;
    return hasNew;
  }

  void checkForUnreadNotifications() {
    hasUnreadNotifications.value = notifications.any((notification) => notification.read == false);
  }

  Future<void> playNotificationSound() async {
    try {
      await audioPlayer.play(AssetSource('sounds/notification_sound.mp3')); // Make sure the path is correct
    } catch (e) {
      print('Error playing notification sound: $e');
    }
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
        checkForUnreadNotifications();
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

  Future<void> acceptRequest(int connectionId) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');
    String url =
        'https://app.asqa-tasko.com/api/connections/accept/$connectionId';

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
        notifications.removeWhere(
            (notification) => notification.connectionId == connectionId);
        print('Zahtjev za konekciju prihvaćen: $connectionId');
        checkForUnreadNotifications();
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

  Future<void> declineRequest(int connectionId) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');
    String url =
        'https://app.asqa-tasko.com/api/connections/decline/$connectionId';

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
        notifications.removeWhere(
            (notification) => notification.connectionId == connectionId);
        print('Zahtjev za konekciju odbijen: $connectionId');
        checkForUnreadNotifications();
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
