import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:task_management_app/model/chat_model/chat_head_model.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class ChatHeadController extends GetxController {
  var chatHeads = <ChatHeadModel>[].obs;
  var searchResults = <ChatHeadModel>[].obs;
  var isSearching = false.obs;
  var selectedUserIds = <int>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchUsers();
  }

  void fetchAllUsers() {
    // Fetch all users logic
  }

  void fetchProjectUsers() {
    // Fetch only users assigned to projects logic
  }

  void toggleUserSelection(int userId) {
    if (selectedUserIds.contains(userId)) {
      selectedUserIds.remove(userId);
    } else {
      selectedUserIds.add(userId);
    }
  }

  Future<void> fetchUsers() async {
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

      if (response.statusCode == 200) {
        var responseData = json.decode(response.body)['data'];
        chatHeads.assignAll(List<ChatHeadModel>.from(responseData.map((user) {
          return ChatHeadModel(
            profileImage:
                user['profile_picture'] ?? 'assets/images/default_profile.png',
            name: user['name'] ?? '',
            lastName: user['last_name'] ?? '',
            userID: user['id'],
            msg: 'Hi !!!',
            time: 'Just now',
            unreadMsg: false,
            connectionStatus: user['connection_status'] ?? 'connect',
          );
        })));
        searchResults.assignAll(chatHeads); // Initially, show all users
      } else {
        Get.snackbar('Error', 'Failed to load users');
      }
    } catch (error) {
      Get.snackbar('Error', 'An error occurred while fetching users');
    }
  }

  Future<List?> fetchSingleUsersConnections(int id) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');
      final response = await http.get(
        Uri.parse('https://app.asqa-tasko.com/api/v1/users/$id'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        var responseData = json.decode(response.body)['data'];
        var connections = responseData['connections'];
        return connections;
      } else {
        Get.snackbar('Error', 'Failed to load user');
        return null;
      }
    } catch (error) {
      Get.snackbar('Error', 'An error occurred while fetching user');
      return null;
    }
  }

  Future<String?> checkConnectionStatus(int userId, int connectionId) async {
    List? connections = await fetchSingleUsersConnections(userId);
    if (connections != null) {
      for (var connection in connections) {
        if ((connection['user_id'] == userId &&
                connection['connection_id'] == connectionId) ||
            (connection['user_id'] == connectionId &&
                connection['connection_id'] == userId)) {
          if (connection['status'] == 'accepted') {
            return 'accepted';
          }
        }
      }
      for (var connection in connections) {
        if ((connection['user_id'] == userId &&
                connection['connection_id'] == connectionId) ||
            (connection['user_id'] == connectionId &&
                connection['connection_id'] == userId)) {
          return connection['status'];
        }
      }
      return 'connect';
    } else {
      return null;
    }
  }

  Future<void> fetchAcceptedConnectionsExcludingCurrentUser() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');
      int currentUserId = int.parse(prefs.getString('user_id') ?? '0');
      final response = await http.get(
        Uri.parse('https://app.asqa-tasko.com/api/v1/users'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        var responseData = json.decode(response.body)['data'];
        chatHeads.assignAll(List<ChatHeadModel>.from(responseData.map((user) {
          return ChatHeadModel(
            profileImage:
                user['profile_picture'] ?? 'assets/images/dummy_chat/amer.jpg',
            name: user['name'] ?? '',
            lastName: user['last_name'] ?? '',
            userID: user['id'],
            msg: 'Hi !!!',
            time: 'Just now',
            unreadMsg: false,
            connectionStatus: user['connection_status'] ?? 'connect',
          );
        })));

        // Filter only accepted connections excluding the current user
        chatHeads.assignAll(chatHeads
            .where((chatHead) =>
                chatHead.connectionStatus == 'accepted' &&
                chatHead.userID != currentUserId)
            .toList());
        searchResults
            .assignAll(chatHeads); // Initially, show all accepted connections
      } else {
        Get.snackbar('Error', 'Failed to load users');
      }
    } catch (error) {
      Get.snackbar('Error', 'An error occurred while fetching users');
    }
  }

  void searchChatHeads(String query) {
    if (query.isEmpty) {
      isSearching.value = false;
      searchResults.assignAll(chatHeads);
    } else {
      isSearching.value = true;
      searchResults.assignAll(chatHeads.where((chatHead) {
        return chatHead.name.toLowerCase().contains(query.toLowerCase()) ||
            chatHead.lastName!.toLowerCase().contains(query.toLowerCase());
      }).toList());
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

    if (response.statusCode == 201) {
      var chatHead =
          chatHeads.firstWhere((element) => element.userID == connectionID);
      chatHead.connectionStatus = 'pending';
      update();
      Get.snackbar('Success', 'Connection sent successfully');
    } else {
      Get.snackbar('Error', 'Failed to send connection');
    }
  }

  List<ChatHeadModel> get getChatHeads => chatHeads;
}
