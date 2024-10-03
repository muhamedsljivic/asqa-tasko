import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:task_management_app/controller/project_controller/project_controller.dart';
import 'dart:convert';
import 'dart:async';

import 'package:task_management_app/model/task_model/invite_employees_model.dart';
import 'package:task_management_app/model/task_model/task_model.dart';

class TaskController extends GetxController {
  var tasks = <TaskModel>[].obs;
  var isLoading = false.obs;
  var isLoadingMore = false.obs;
  var taskType = 0.obs;
  var hasMoreComments = true.obs;
  int currentPage = 1;
  var selectedStatus = "".obs;
  Timer? _timer;
  int? projectsId;
  var comments = RxList<CommentModel>();

  final List<InviteEmployeesModel> allEmployees = [
    InviteEmployeesModel(
      profileImage: 'assets/images/dummy_public_accounts/d1.png',
      name: 'Livia Lipshutz',
      status: 'UI UX Designer',
      isSelected: false,
    ),
    InviteEmployeesModel(
      profileImage: 'assets/images/dummy_public_accounts/d2.png',
      name: 'Maren Lubin',
      status: 'UI UX Designer',
      isSelected: false,
    ),
  ];

  List<InviteEmployeesModel> get getAllEmployees => allEmployees;

  void selectEmployees(
    String? profileImage,
    String name,
    String status,
    bool isSelected,
    int index,
  ) {
    var data = allEmployees[index];
    data.isSelected = !data.isSelected;
    update();
  }

  void choseTaskType(int index) {
    taskType.value = index;
    update();
  }

  @override
  void onInit() {
    super.onInit();
    tasks.listen((taskList) {
      checkAndUpdateProjectStatus();
    });
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }

  void startAutoRefresh() {
    _timer = Timer.periodic(Duration(minutes: 5), (timer) {
      // fetchTasks();
    });
  }

  void checkAndUpdateProjectStatus() {
    if (projectsId != null) {
      ProjectController projectController = Get.find<ProjectController>();
      projectController.fetchProject(projectsId!);
      print('Tasks updated, checking project status...');
    }
  }
  

  void fetchTasks(int? projectId) async {
    isLoading.value = true;

    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');

      final response = await http.get(
        Uri.parse(
            'https://app.asqa-tasko.com/api/v1/projects/$projectId/tasks'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        var responseData = json.decode(response.body);

        if (responseData['data'] is List) {
          var data = responseData['data'] as List;

          tasks.value = data.map((json) => TaskModel.fromJson(json)).toList();
        } else {
          print(
              'Error: Expected a list, but got ${responseData['data'].runtimeType}');
          tasks.value = [];
        }
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load tasks');
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> addTask(String title, String description, int projectId,
      int assigneeID, String? status) async {
    isLoading.value = true;

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    final response = await http.post(
      Uri.parse('https://app.asqa-tasko.com/api/v1/tasks'),
      headers: {
        "Accept": "application/json",
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
      body: json.encode({
        'name': title,
        'description': description,
        "status": status ?? "starting",
        'projects_id': projectId,
        "assignee_to_id": assigneeID,
      }),
    );

    isLoading.value = false;

    if (response.statusCode == 201) {
      var responseData = json.decode(response.body);
      var newTask = TaskModel.fromJson(responseData['data']);
      tasks.add(newTask);
      return true;
    } else {
      Get.snackbar('Error', 'Failed to add task');
      return false;
    }
  }

  List<TaskModel> get getTasks => tasks.toList();

  void selectTasksToDo(String taskName, bool isSelected, int index) {
    var data = tasks[index];
    data.isSelected = !data.isSelected;
    tasks[index] = data; // Update the task in the list
    update();
  }

  Future<bool> deleteTask(int taskID) async {
    try {
      isLoading.value = true;

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');

      final response = await http.delete(
        Uri.parse('https://app.asqa-tasko.com/api/v1/tasks/$taskID'),
        headers: {
          "Accept": "application/json",
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 204) {
        // HTTP status 204 znači da je uspješno obrisano bez sadržaja u odgovoru
        tasks.removeWhere((task) => task.taskID == taskID);
        update();
        Get.snackbar("Success", "Task is deleted",
            snackPosition: SnackPosition.TOP);
        return true;
      } else {
        Get.snackbar("Error", "Failed to delete task",
            snackPosition: SnackPosition.TOP);
        return false;
      }
    } catch (error) {
      print("Error: $error");
      Get.snackbar("Error", "An error occurred while deleting the task",
          snackPosition: SnackPosition.TOP);
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> addComment(int taskId, String content) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');
    String? userId =
        prefs.getString('user_id'); // Get user_id from SharedPreferences

    if (userId == null) {
      Get.snackbar('Error', 'User not logged in');
      return;
    }

    final response = await http.post(
      Uri.parse('https://app.asqa-tasko.com/api/v1/comments'),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
      body: json.encode({
        'content': content,
        'taskid_id': taskId,
        'userid_id': int.parse(userId),
      }),
    );

    if (response.statusCode == 201) {
      var responseData = json.decode(response.body);
      var newComment = CommentModel.fromJson(responseData['data']);
      var task = tasks.firstWhere((task) => task.taskID == taskId);
      task.comments.add(newComment);
      loadMoreComments(taskId);
      update();
    } else {
      Get.snackbar('Error', 'Failed to add comment');
    }
  }

//load more comments
  Future<void> loadMoreComments(int taskId) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');
      final response = await http.get(
        Uri.parse(
            'https://app.asqa-tasko.com/api/v1/tasks/${taskId}/comments?page=${currentPage}'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );
      print(response.statusCode);
      print("TASK ID ${taskId}");

      if (response.statusCode == 200) {
        var responseData = json.decode(response.body);
        print("Error ${responseData}");
        if (responseData is List) {
          var newComments = responseData.map<CommentModel>((json) {
            return CommentModel.fromJson(json);
          }).toList();

          if (newComments.isNotEmpty) {
            // Append new comments instead of replacing the list
            comments.addAll(newComments);
            currentPage++; // Increment page number
          } else {
            comments.clear();
          }

          if (newComments.length < 10) {
            // No more comments to load
            hasMoreComments.value = false;
          }
        } else {
          // Handle unexpected response format
          hasMoreComments.value = false;
          Get.snackbar('Error', 'Unexpected response format.');
        }
      } else {
        // Handle error status
        Get.snackbar('Error',
            'Failed to load more comments. Status code: ${response.statusCode}');
      }
    } catch (e) {
      print("Error loading more comments: $e");
      Get.snackbar('Error', 'An error occurred while loading more comments');
    } finally {
      isLoadingMore.value = false;
    }
  }

  //fetch comments

  Future<void> fetchComments(int taskId) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');
      String? userId = prefs.getString('user_id');

      if (userId == null) {
        Get.snackbar('Error', 'User not logged in');
        return;
      }

      final response = await http.get(
        Uri.parse(
            'https://app.asqa-tasko.com/api/v1/tasks/$taskId/comments?page=$currentPage'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        var responseData = json.decode(response.body);
        print(responseData);
        if (responseData is List) {
          var newComments = responseData.map<CommentModel>((json) {
            return CommentModel.fromJson(json);
          }).toList();

          comments.assignAll(newComments);

          if (newComments.length < 10) {
            hasMoreComments.value = false;
          } else {
            hasMoreComments.value = true;
          }
        } else {
          hasMoreComments.value = false;
          print('Unexpected response format: ${responseData}');
        }
      } else {
        print('Failed to fetch comments. Status code: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching comments: $e');
    }
  }

  Future<void> fetchTaskDetails(int taskId) async {
    isLoading.value = true;
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    final response = await http.get(
      Uri.parse('https://app.asqa-tasko.com/api/v1/tasks/$taskId'),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      var responseData = json.decode(response.body);

      var updatedTask = TaskModel.fromJson(responseData['data']);
      selectedStatus.value = responseData['data']['status'] == null
          ? 'starting'
          : responseData['data']['status'];
      print("Single task");
      int index = tasks.indexWhere((task) => task.taskID == taskId);
      if (index != -1) {
        tasks[index] = updatedTask;
      } else {
        tasks.add(updatedTask);
      }
      update();
    } else {
      Get.snackbar('Error', 'Failed to fetch task details');
    }
    isLoading.value = false;
  }

  Future<void> updateTask(int taskId, String title, String description,
      int assigneeId, String status) async {
    try {
      isLoading.value = true;

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');

      String dueDate = DateFormat('yyyy-MM-dd').format(DateTime.now());

      final response = await http.put(
        Uri.parse('https://app.asqa-tasko.com/api/v1/tasks/$taskId'),
        headers: {
          "Accept": "application/json",
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: json.encode({
          'name': title,
          'description': description,
          'due_date': dueDate,
          "assignee_to_id": assigneeId,
          'status': status,
        }),
      );

      print('Status Code: ${response.statusCode}');
      print('Response Body: ${response.body}');

      if (response.statusCode == 202) {
        var responseData = json.decode(response.body);
        var updatedTask = TaskModel.fromJson(responseData['data']);
        int index = tasks.indexWhere((task) => task.taskID == taskId);
        if (index != -1) {
          tasks[index] = updatedTask;
          update();

          // Zatvorimo trenutni ekran (vraćamo se na prethodni)
          Get.back();

          // Prikazujemo poruku uspjeha na vrhu ekrana
          Get.snackbar('Success', 'Task updated successfully',
              snackPosition: SnackPosition.TOP);
        } else {
          // Zatvorimo trenutni ekran (vraćamo se na prethodni)
          Get.back();

          // Prikazujemo poruku o grešci na vrhu ekrana ako zadatak nije pronađen
          Get.snackbar('Error', 'Task not found',
              snackPosition: SnackPosition.TOP);
        }
      } else {
        // Zatvorimo trenutni ekran (vraćamo se na prethodni)
        Get.back();

        // Prikazujemo poruku o grešci na vrhu ekrana ako zadatak nije ažuriran
        Get.snackbar('Error', 'Failed to update task',
            snackPosition: SnackPosition.TOP);
      }
    } catch (error) {
      // Zatvorimo trenutni ekran (vraćamo se na prethodni)
      Get.back();

      // Prikazujemo poruku o grešci na vrhu ekrana u slučaju izuzetka
      Get.snackbar('Error', 'Failed to update task',
          snackPosition: SnackPosition.TOP);
    } finally {
      isLoading.value = false;
    }
  }

  String getReadableStatus(String status) {
    switch (status) {
      case 'starting':
        return 'Starting';
      case 'in_progress':
        return 'In Progress';
      case 'completed':
        return 'Completed';
      default:
        return 'Unknown';
    }
  }
}
