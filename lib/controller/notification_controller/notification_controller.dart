import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:task_management_app/model/notification_model/notification_model.dart';
import 'dart:async';

class NotificationController extends GetxController {
  var notifications = <NotificationModel>[].obs;
  var isLoading = false.obs;
  var unreadNotificationCount = 0.obs; // Dodali smo ovu varijablu
  List<int> previousNotificationIds = [];

  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    fetchNotifications();
    fetchUnreadNotificationCount();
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
      fetchUnreadNotificationCount();
    });
  }

  // Metoda za dohvaćanje notifikacija
  Future<void> fetchNotifications() async {
    isLoading.value = true;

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

      if (response.statusCode == 200) {
        final responseData = json.decode(response.body);
        if (responseData is List) {
          List<NotificationModel> newNotifications = responseData
              .map((json) => NotificationModel.fromJson(json))
              .toList();

          newNotifications.sort((a, b) => b.createdAt.compareTo(a.createdAt));
          bool hasNewNotifications = checkForNewNotifications(newNotifications);

          notifications.value = newNotifications;

          if (hasNewNotifications) {
            // Ovdje možete pokrenuti zvuk notifikacije ili neku drugu akciju
          }
        } else if (responseData is Map && responseData.containsKey('message')) {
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
      print('Token nedostaje');
    }

    isLoading.value = false;
  }

  // Metoda za dohvaćanje broja nepročitanih notifikacija
  Future<void> fetchUnreadNotificationCount() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    if (token != null) {
      final response = await http.get(
        Uri.parse('https://app.asqa-tasko.com/api/v1/notifications/unread-count'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final responseData = json.decode(response.body);
        unreadNotificationCount.value = responseData['unread_count'] ?? 0;
      } else {
        print(
            'Failed to fetch unread notifications count. Status code: ${response.statusCode}');
        print('Response body: ${response.body}');
      }
    } else {
      print('Token nedostaje');
    }
  }

  // Provjera ima li novih notifikacija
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

  // Označavanje notifikacije kao pročitane
  Future<void> markAsRead(int notificationId) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');
    String url =
        'https://app.asqa-tasko.com/api/v1/notifications/$notificationId/read';

    if (token != null) {
      final response = await http.put(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        notifications
            .removeWhere((notification) => notification.id == notificationId);
        print('Notifikacija označena kao pročitana: $notificationId');

        // Ažuriraj broj nepročitanih notifikacija
        if (unreadNotificationCount.value > 0) {
          unreadNotificationCount.value--;
        }
      } else {
        Get.snackbar('Greška', 'Neuspješno označavanje notifikacije');
        print(
            'Neuspješno označavanje notifikacije. Status kod: ${response.statusCode}');
        print('Tijelo odgovora: ${response.body}');
      }
    } else {
      print('Token nedostaje');
    }
  }

  // Prihvaćanje zahtjeva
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
        notifications
            .removeWhere((notification) => notification.connectionId == connectionId);
        print('Zahtjev za konekciju prihvaćen: $connectionId');

        // Ažuriraj broj nepročitanih notifikacija
        if (unreadNotificationCount.value > 0) {
          unreadNotificationCount.value--;
        }
      } else {
        Get.snackbar('Greška', 'Neuspješno prihvatanje zahtjeva za konekciju');
        print(
            'Neuspješno prihvatanje zahtjeva za konekciju. Status kod: ${response.statusCode}');
        print('Tijelo odgovora: ${response.body}');
      }
    } else {
      print('Token nedostaje');
    }
  }

  // Odbijanje zahtjeva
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
        notifications
            .removeWhere((notification) => notification.connectionId == connectionId);
        print('Zahtjev za konekciju odbijen: $connectionId');

        // Ažuriraj broj nepročitanih notifikacija
        if (unreadNotificationCount.value > 0) {
          unreadNotificationCount.value--;
        }
      } else {
        Get.snackbar('Greška', 'Neuspješno odbijanje zahtjeva za konekciju');
        print(
            'Neuspješno odbijanje zahtjeva za konekciju. Status kod: ${response.statusCode}');
        print('Tijelo odgovora: ${response.body}');
      }
    } else {
      print('Token nedostaje');
    }
  }
}
