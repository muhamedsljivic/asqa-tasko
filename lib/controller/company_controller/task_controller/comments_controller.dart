import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class CommentsController extends GetxController {
  RxList<CommentModel> comments = RxList<CommentModel>();

  @override
  void onInit() {
    super.onInit();
    // Example: Fetch comments on initialization
    fetchComments();
  }

  void fetchComments() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    final response = await http.get(
      Uri.parse('https://app.asqa-tasko.com/api/v1/comments'),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      // Parse JSON response
      final jsonData = jsonDecode(response.body);
      final List<dynamic> data = jsonData['data'];

      // Clear existing comments
      comments.clear();

      // Map response data to CommentModel objects
      data.forEach((item) {
        comments.add(CommentModel.fromJson(item));
      });

      // Print comments for verification
      comments.forEach((comment) {
        print('Comment ID: ${comment.id}, Content: ${comment.content}');
      });
    } else {
      Get.snackbar('Error', 'Failed to load comments');
    }
  }
}
// comment_model.dart

class CommentModel {
  int id;
  String content;
  String createdAt;
  int taskId;
  int userId;
  int ownerId;
  String userName; // New property for user name
  String lastName; // New property for user name

  CommentModel({
    required this.id,
    required this.content,
    required this.createdAt,
    required this.taskId,
    required this.userId,
    required this.ownerId,
    required this.userName,
    required this.lastName,
  });

  factory CommentModel.fromJson(Map<String, dynamic> json) {
    return CommentModel(
      id: json['id'],
      content: json['content'],
      createdAt: json['created_at'],
      taskId: json['taskid_id'],
      userId: json['userid_id'],
      ownerId: json['owner_id'],
      userName: json['owner']
          ['name'], // Assuming user name is under 'name' in 'userid' object
      lastName: json['owner'][
          'last_name'], // Assuming user name is under 'name' in 'userid' object
    );
  }
}
