import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:task_management_app/model/chat_model/chat_head_model.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class ChatHeadController extends GetxController {
  var chatHeads = <ChatHeadModel>[].obs;
  @override
  void onInit() {
    super.onInit();
    fetchUsers();
  }

  List<ChatHeadModel> dummyChats = [
    ChatHeadModel(
      userID: 1,
      profileImage: 'assets/images/dummy_chat/halil.jpg',
      name: 'Halil',
      lastName: "Hodzic",
      msg: 'Hi !!!',
      time: '1 minute ago',
      online: true,
      unreadMsg: true,
    ),
    ChatHeadModel(
      userID: 2,
      profileImage: 'assets/images/dummy_chat/ademir.jpg',
      name: 'Ademir',
      lastName: "Avdic",
      msg: 'Nice to meet you!!!',
      time: '1 minute ago',
      online: true,
      unreadMsg: false,
    ),
    ChatHeadModel(
      userID: 3,
      profileImage: 'assets/images/dummy_chat/amer.jpg',
      name: 'Amer',
      lastName: "Stovrag",
      msg: 'I am from USA, What about ?',
      time: '3 minutes ago',
      online: false,
      unreadMsg: false,
    ),
  ];
  void fetchUsers() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');

      final response = await http.get(
        Uri.parse('https://app.asqa-tasko.com/api/v1/users'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );
      print(response.statusCode);

      if (response.statusCode == 200) {
        var responseData = json.decode(response.body)['data'];
        print(responseData);
        chatHeads.assignAll(List<ChatHeadModel>.from(responseData.map((user) {
          return ChatHeadModel(
            profileImage:
                user['profile_picture'] ?? 'assets/images/default_profile.png',
            name: user['name'] ?? '',
            lastName: user['last_name'] ?? '',
            userID: user['id'],
            msg: 'Hi !!!', // Placeholder for message
            time: 'Just now', // Placeholder for time
            online: true, // Placeholder for online status
            unreadMsg: false, // Placeholder for unread message status
          );
        })));
      } else {
        Get.snackbar('Error', 'Failed to load users');
      }
    } catch (error) {
      print(error);
    }
  }

  Future<void> sendConnection(int userID, int connectionID) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    final response = await http.post(
      Uri.parse('https://app.asqa-tasko.com/api/connections/send'),
      headers: {
        "Accept": "application/json",
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
      body: json.encode({
        'user_id': userID,
        'connection_id': connectionID,
      }),
    );

    print('Status Code: ${response.statusCode}');
    print('Response Body: ${response.body}');
    print(token);

    if (response.statusCode == 201) {
      Get.snackbar('Success', 'Connection sent successfully');
    } else {
      Get.snackbar('Error', 'Failed to send connection');
    }
  }

  List<ChatHeadModel> get getChatHeads => chatHeads;

  List<ChatHeadModel> get getDummyChats => dummyChats;
}
