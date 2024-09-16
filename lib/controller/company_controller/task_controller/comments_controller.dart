// import 'dart:convert';
// import 'package:get/get.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:task_management_app/model/task_model/task_model.dart';

// class CommentsController extends GetxController {
//   RxList<CommentModel> comments = RxList<CommentModel>();

//   @override
//   void onInit() {
//     super.onInit();
//     fetchComments();
//   }

//   void fetchComments() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String? token = prefs.getString('token');

//     final response = await http.get(
//       Uri.parse('https://app.asqa-tasko.com/api/v1/comments'),
//       headers: {
//         'Authorization': 'Bearer $token',
//         'Content-Type': 'application/json',
//       },
//     );

//     if (response.statusCode == 200) {
//       final jsonData = jsonDecode(response.body);
//       final List<dynamic> data = jsonData['data'];

//       comments.clear();

//       data.forEach((item) {
//         comments.add(CommentModel.fromJson(item));
//       });

//       comments.forEach((comment) {
//         print('Comment ID: ${comment.id}, Content: ${comment.content}');
//       });
//     } else {
//       Get.snackbar('Error', 'Failed to load comments');
//     }
//   }

//   Future<void> addComment(int taskId, String content) async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String? token = prefs.getString('token');
//     String? userId = prefs.getString('user_id');

//     if (userId == null) {
//       Get.snackbar('Error', 'User not logged in');
//       return;
//     }

//     final response = await http.post(
//       Uri.parse('https://app.asqa-tasko.com/api/v1/comments'),
//       headers: {
//         'Authorization': 'Bearer $token',
//         'Content-Type': 'application/json',
//       },
//       body: json.encode({
//         'content': content,
//         'taskid_id': taskId,
//         'userid_id': int.parse(userId),
//       }),
//     );

//     if (response.statusCode == 201) {
//       fetchComments(); // Refresh comments after adding a new comment
//       Get.snackbar('Success', 'Comment added successfully');
//     } else {
//       Get.snackbar('Error', 'Failed to add comment');
//     }
//   }
// }
