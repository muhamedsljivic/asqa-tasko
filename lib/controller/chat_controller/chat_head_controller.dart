import 'dart:async';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:task_management_app/model/chat_model/chat_head_model.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class ChatHeadController extends GetxController {
  var chatHeads = <ChatHeadModel>[].obs;
  var searchResults = <ChatHeadModel>[].obs;
  var searchResultsProject = <ChatHeadModel>[].obs;
  var usersOnProject = <ChatHeadModel>[].obs;
  var connectedUsers = <ChatHeadModel>[].obs;
  var isSearching = false.obs;
  var isSearchingConnections = false.obs;
  var selectedUserIds = <int>[].obs;
  var connections = <ChatHeadModel>[].obs;
  var connectionsSearch = <ChatHeadModel>[].obs;
   String? token;

  var currentPage = 1.obs;
  var totalPages = 1.obs;
  var usersPerPage = 20;
  var currentPageConnections = 1.obs;
  var totalPagesConnections = 1.obs;
  var usersPerPageConnections = 5;
  var isLoadingMoreConnections = false.obs;
  var connectionCooldowns = <int, DateTime>{}.obs;
  var isCanceledRequest = false.obs;

  var cooldowns = <int, Timer>{}.obs;
  var cooldownTimers = <int, int>{}.obs;

  void cancelledRequest() {
    isCanceledRequest.value = false;
  }

  List<ChatHeadModel> getRecommendedUsers() {
    return searchResults
        .where((user) => user.connectionStatus != 'accepted')
        .toList();
  }

  @override
  void onInit() {
    super.onInit();
    loadFunctions();
  }

  void loadFunctions() async {
    await fetchUsers();
    await fetchConnections();
  }

  void toggleUserSelection(int userId) {
    if (selectedUserIds.contains(userId)) {
      selectedUserIds.remove(userId);
    } else {
      selectedUserIds.add(userId);
    }
  }

  final Map<int, DateTime> _connectionCooldowns = {};
  final Map<int, bool> _isRequestCanceled = {};

  Future<void> fetchUsers({int page = 1, int limit = 20}) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');
      int currentUserId = int.parse(prefs.getString('user_id') ?? '0');

      // Fetch all connections for the current user
      final connectionsResponse = await http.get(
        Uri.parse('https://app.asqa-tasko.com/api/connections/my'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      Map<int, String> userConnectionStatus = {};

      if (connectionsResponse.statusCode == 200) {
        var connectionsData = json.decode(connectionsResponse.body);

        for (var connectionData in connectionsData) {
          int connectedUserId;
          String status = connectionData['status'];

          if (connectionData['user_id'] == currentUserId) {
            connectedUserId = connectionData['connection_id'];
          } else {
            connectedUserId = connectionData['user_id'];
          }

          userConnectionStatus[connectedUserId] = status;
        }
      }

      // Now fetch the users
      final response = await http.get(
        Uri.parse(
            'https://app.asqa-tasko.com/api/v1/users?page=$page&limit=$limit'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        var responseData = json.decode(response.body);
        var usersData = responseData['data'];
        totalPages.value = responseData['total_pages'] ?? 1;

        if (page == 1) {
          chatHeads.clear();
        }

        chatHeads.addAll(List<ChatHeadModel>.from(usersData.map((user) {
          int userId = user['id'];
          String connectionStatus = userConnectionStatus[userId] ?? 'connect';

          return ChatHeadModel(
            profileImage:
                user['profile_picture'] ?? 'assets/images/default_profile.png',
            name: user['name'] ?? '',
            lastName: user['last_name'] ?? '',
            userID: userId,
            msg: 'Hi !!!',
            time: 'Just now',
            unreadMsg: false,
            connectionStatus: connectionStatus,
            email: user['email'],
            connections:
                List<Map<String, dynamic>>.from(user['connections'] ?? []),
            connectionID: userId,
          );
        })));
        searchResults.assignAll(chatHeads);
      } else {
        Get.snackbar('Error', 'Failed to load users');
      }
    } catch (error) {
      print(error);
    }
  }

  Map<String, dynamic>? findConnection(int connectionID, int currentUserID) {
    for (var chatHead in chatHeads) {
      if (chatHead.userID == currentUserID) {
        for (var connection in chatHead.connections!) {
          print(connection);
          if (connection['connection_id'] == connectionID) {
            print(connection['id']);

            return connection;
          }
        }
      }
    }
    return null;
  }

  Future<void> fetchConnections() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  String? token = prefs.getString('token');
  int currentUserId = int.parse(prefs.getString('user_id') ?? '0');

  final response = await http.get(
    Uri.parse('https://app.asqa-tasko.com/api/connections/my'),
    headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $token',
    },
  );

  if (response.statusCode == 200) {
    var responseData = json.decode(response.body);

    print('Response Data: $responseData');

    connections.clear();

    connections.addAll(List<ChatHeadModel>.from(responseData.map((connectionData) {
      int connectedUserId = connectionData['connection_id'] == currentUserId
          ? connectionData['user_id']
          : connectionData['connection_id'];

      String fullName = connectionData['full_name'] ?? '';
      String firstName = '';
      String lastName = '';

      if (fullName.contains(' ')) {
        var names = fullName.split(' ');
        firstName = names[0];
        lastName = names.sublist(1).join(' ');
      } else {
        firstName = fullName;
      }

      return ChatHeadModel(
        profileImage: connectionData['profile_picture'] ?? 'assets/images/default_profile.png',
        name: firstName,
        lastName: lastName,
        connectionID: connectionData['id'],
        userID: connectedUserId,
        msg: 'Hi !!!',
        time: 'Just now',
        unreadMsg: false,
        connectionStatus: connectionData['status'],
        email: connectionData['email'],
      );
    })));

    print('Connections fetched: ${connections.length}');
    for (var connection in connections) {
      print('Connection: ${connection.name} ${connection.lastName}, UserID: ${connection.userID}');
    }

    connectionsSearch.assignAll(connections);
    update(); // Notify UI to refresh
  } else {
    print('Failed to load connections. Status code: ${response.statusCode}');
    print('Response body: ${response.body}');
  }
}

  // Method to load more users
  void loadMoreUsers() {
    if (currentPage.value < totalPages.value) {
      currentPage.value++;
      fetchUsers(page: currentPage.value, limit: usersPerPage);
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
      // Get.snackbar('Error', 'An error occurred while fetching user');
      return null;
    }
  }


 Future<String?> checkConnectionStatus(int userId, int connectionId) async {
  List? connections = await fetchSingleUsersConnections(userId);
  List? connections2 = await fetchSingleUsersConnections(connectionId);

  if (connections != null && connections2 != null) {
    // Provjera statusa konekcije u prvoj listi
    for (var connection in connections) {
      if (connection['user_id'] == userId && connection['connection_id'] == connectionId) {
        // Trenutni korisnik je inicijator
        if (connection['status'] == 'pending') {
          return 'cancel_request'; // Prikazuje "Cancel Request" za inicijatora
        }
        return connection['status'];
      } else if (connection['user_id'] == connectionId && connection['connection_id'] == userId) {
        // Trenutni korisnik je primalac
        if (connection['status'] == 'pending') {
          return 'should_confirm'; // Prikazuje "Accept" za primaoca
        }
        return connection['status'];
      }
    }

    // Provjera statusa konekcije u drugoj listi
    for (var connection in connections2) {
      if (connection['user_id'] == userId && connection['connection_id'] == connectionId) {
        // Trenutni korisnik je inicijator
        if (connection['status'] == 'pending') {
          return 'cancel_request'; // Prikazuje "Cancel Request" za inicijatora
        }
        return connection['status'];
      } else if (connection['user_id'] == connectionId && connection['connection_id'] == userId) {
        // Trenutni korisnik je primalac
        if (connection['status'] == 'pending') {
          return 'should_confirm'; // Prikazuje "Accept" za primaoca
        }
        return connection['status'];
      }
    }
  }

  return 'connect'; // Ako nema konekcije, vraća "Connect"
}


  Future<void> fetchAcceptedConnectionsExcludingCurrentUser() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');
      int currentUserId = int.parse(prefs.getString('user_id') ?? '0');
      final response = await http.get(
        Uri.parse('https://app.asqa-tasko.com/api/v1/users/${currentUserId}'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        var responseData = json.decode(response.body)['data'];
        List<ChatHeadModel> acceptedConnections = [];

        for (var user in responseData) {
          List connections = user['connections'] ?? [];
          bool isAccepted = connections.any((conn) =>
              conn['status'] == 'accepted' &&
              conn['connection_id'] != currentUserId);
          if (isAccepted && user['id'] != currentUserId) {
            acceptedConnections.add(ChatHeadModel(
              profileImage:
                  user['profile_picture'] ?? 'assets/images/profile_icon.png',
              name: user['name'] ?? '',
              connectionID: user['id'],
              lastName: user['last_name'] ?? '',
              userID: user['id'],
              msg: 'Hi !!!',
              time: 'Just now',
              unreadMsg: false,
              connectionStatus: 'accepted',
            ));
          }
        }

        chatHeads.assignAll(acceptedConnections);
        // searchResultsProject.assignAll(chatHeads);
      } else {
        Get.snackbar('Error', 'Failed to load users');
      }
    } catch (error) {
      // Get.snackbar('Error', 'An error occurred while fetching users');
    }
  }

  Future<void> fetchProjectUsers() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');
      final response = await http.get(
        Uri.parse('https://app.asqa-tasko.com/api/connections/my'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );
      if (response.statusCode == 200) {
        var responseData = json.decode(response.body);
        List<ChatHeadModel> acceptedConnections = [];

        // Extracting connections and filtering for accepted ones
        List connections = responseData ?? [];
        for (var conn in connections) {
          if (conn['status'] == 'accepted') {
            acceptedConnections.add(ChatHeadModel(
                profileImage:
                    conn['profile_picture'] ?? 'assets/images/profile_icon.png',
                name: conn['full_name'] ?? '',
                lastName: conn['last_name'] ?? '',
                userID: conn['connection_id'],
                connectionID: conn['id'],
                msg: 'Hi !!!',
                time: 'Just now',
                unreadMsg: false,
                connectionStatus: 'accepted',
                email: conn['email']));
          }
        }
        searchResultsProject.assignAll(acceptedConnections);
        usersOnProject.assignAll(acceptedConnections);
      } else {
        Get.snackbar('Error', 'Failed to load users');
      }
    } catch (error) {
      // Get.snackbar('Error', 'An error occurred while fetching users');
      usersOnProject.clear();
      searchResultsProject.clear();
      print(error);
    }
  }

  void searchProjectConnections(String query) {
    if (query.isEmpty) {
      searchResultsProject.assignAll(usersOnProject);
    } else {
      var filteredResults = usersOnProject.where((user) {
        return user.name.toLowerCase().contains(query.toLowerCase()) ||
            user.lastName!.toLowerCase().contains(query.toLowerCase());
      }).toList();

      searchResultsProject.assignAll(filteredResults);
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

  void searchChatHeadsConnections(String query) {
    if (query.isEmpty) {
      isSearchingConnections.value = false;
      connectionsSearch.assignAll(connections);
    } else {
      isSearchingConnections.value = true;
      connectionsSearch.assignAll(connections.where((chatHead) {
        return chatHead.name.toLowerCase().contains(query.toLowerCase());
      }).toList());
      
    }
  }

  Future<void> acceptRequest(int userID) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');
    String url = 'https://app.asqa-tasko.com/api/connections/accept/$userID';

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
        print('Zahtjev za konekciju prihvaćen: $userID');
        fetchConnections();
        fetchUsers();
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

  // Future<void> sendConnection(int userID, int connectionID) async {
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   String? token = prefs.getString('token');

  //   final response = await http.post(
  //     Uri.parse('https://app.asqa-tasko.com/api/connections/send'),
  //     headers: {
  //       "Accept": "application/json",
  //       'Authorization': 'Bearer $token',
  //       'Content-Type': 'application/json',
  //     },
  //     body: json.encode({
  //       'user_id': userID,
  //       'connection_id': connectionID,
  //     }),
  //   );

  //   if (response.statusCode == 201) {
  //     var chatHead =
  //         chatHeads.firstWhere((element) => element.userID == connectionID);
  //     chatHead.connectionStatus = 'pending';
  //     update();
  //     Get.snackbar('Success', 'Connection sent successfully');
  //   } else {
  //     Get.snackbar('Error', 'Failed to send connection');
  //   }
  // }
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
    print(response.statusCode);

    if (response.statusCode == 201) {
      await fetchUsers();
      await fetchConnections();
      update(); 
      Get.snackbar('Success', 'Connection sent successfully');
    } else {
      Get.snackbar('Error', 'Failed to send connection');
    }
  }

  Future<void> removeConnection(int connectionID) async {
    print(
        'Attempting to delete connection with ID: $connectionID'); // Log the connection ID

    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');

      // API endpoint for deleting the connection
      final url = Uri.parse(
          'https://app.asqa-tasko.com/api/connections/remove/$connectionID');

      // Sending the DELETE request
      final response = await http.delete(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      // Check the response status
      if (response.statusCode == 200) {
        // Connection successfully deleted
        print('Connection successfully deleted: $connectionID');

        // Remove from local connections list
        connections
            .removeWhere((connection) => connection.userID == connectionID);
        connectionsSearch
            .removeWhere((connection) => connection.userID == connectionID);
        print(connectionsSearch);
        fetchConnections();
        fetchProjectUsers();
        update(); // Update the UI

        Get.snackbar('Success', 'Connection successfully deleted');
      } else {
        // Error deleting connection
        Get.snackbar('Error', 'Failed to delete connection');
        print(
            'Failed to delete connection. Status code: ${response.statusCode}');
        print('Response body: ${response.body}');
      }
    } catch (error) {
      // Handle the error
      Get.snackbar('Error', 'An error occurred while deleting the connection');
      print('Error: $error');
    }
  }

  void startCooldown(int userId) {
    if (cooldowns.containsKey(userId)) {
      cooldowns[userId]!.cancel(); // Cancel any existing timer for the user
    }

    cooldownTimers[userId] = 100; // 5 minutes in seconds

    cooldowns[userId] = Timer.periodic(Duration(seconds: 1), (timer) {
      if (cooldownTimers[userId]! <= 0) {
        cooldowns[userId]!.cancel();
        cooldownTimers.remove(userId);
        cooldowns.remove(userId);
      } else {
        cooldownTimers[userId] = cooldownTimers[userId]! - 1;
      }
    });
  }

  // Method to check if a user is on cooldown
  bool isOnCooldown(int userId) {
    return cooldownTimers.containsKey(userId);
  }

  int getCooldownInSeconds(int userId) {
    if (cooldownTimers.containsKey(userId)) {
      return cooldownTimers[userId]!;
    }
    return 0;
  }

  // Method to get the remaining cooldown time
  String getCooldownTime(int userId) {
    if (cooldownTimers.containsKey(userId)) {
      int seconds = cooldownTimers[userId]!;
      int minutes = seconds ~/ 60;
      seconds = seconds % 60;
      return '${minutes}:${seconds.toString().padLeft(2, '0')}';
    }
    return '';
  }

  Future<void> cancelConnection(int connectionID) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    final response = await http.post(
      Uri.parse(
          'https://app.asqa-tasko.com/api/connections/cancel/$connectionID'),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      isCanceledRequest.value = true;
      // Ukloni konekciju lokalno koristeći connectionID
      connections
          .removeWhere((connection) => connection.connectionID == connectionID);
      connectionsSearch
          .removeWhere((connection) => connection.connectionID == connectionID);

      // Postavi cooldown od 5 minuta
      _connectionCooldowns[connectionID] =
          DateTime.now().add(Duration(minutes: 5));
       await fetchUsers();
      await fetchConnections();
      update();
    } else {
      Get.snackbar('Error', 'Failed to cancel connection request');
    }
  }

  bool isCooldownActive(int connectionID) {
    final cooldownEndTime = _connectionCooldowns[connectionID];
    if (cooldownEndTime == null) {
      return false;
    }
    return cooldownEndTime.isAfter(DateTime.now());
  }

  bool isRequestCanceled(int connectionID) {
    return _isRequestCanceled.containsKey(connectionID) &&
        _isRequestCanceled[connectionID]!;
  }

  int? getRemainingCooldownTime(int connectionID) {
    return cooldownTimers[connectionID];
  }

  List<ChatHeadModel> get getChatHeads => chatHeads;
}
