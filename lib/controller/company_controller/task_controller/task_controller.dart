import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'dart:async';


import 'package:task_management_app/model/task_model/invite_employees_model.dart';
import 'package:task_management_app/model/task_model/task_model.dart';

class TaskController extends GetxController {
  var tasks = <TaskModel>[].obs;
  var isLoading = false.obs;
  var taskType = 0.obs;
  Timer? _timer;
  int? projectsId;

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

  void fetchTasks(int? projectID) async {
    isLoading.value = true;

    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');
      print('Token: $token');

      final response = await http.get(
        Uri.parse('https://app.asqa-tasko.com/api/v1/tasks'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      print('Response status code: ${response.statusCode}');
      print('Response body: ${response.body}');

      if (response.statusCode == 200) {
        var responseData = json.decode(response.body);
        print('Response data: $responseData');

        if (responseData['data'] is List) {
          var data = responseData['data'] as List;

          tasks.value = data
              .map((json) => TaskModel.fromJson(json))
              .where((task) => task.projectsId == projectID)
              .toList();
          print('Number of tasks: ${tasks.length}');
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

  Future<bool> addTask(
      String title, String description, int projectId, int asigneeID) async {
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
        "status": "starting",
        'projects_id': projectId,
        "assignee_to_id": asigneeID,
      }),
    );

    print('Status Code: ${response.statusCode}');
    print('Response Body: ${response.body}');
    print(token);

    isLoading.value = false;

    if (response.statusCode == 201) {
      var responseData = json.decode(response.body);
      var newTask = TaskModel.fromJson(responseData['data']);
      tasks.add(newTask);
      Get.snackbar('Success', 'Task added successfully');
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

  void deleteTask(int? taskID) async {
    isLoading.value = true;

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    final response = await http.delete(
      Uri.parse('https://app.asqa-tasko.com/api/v1/tasks/${taskID}'),
      headers: {
        "Accept": "application/json",
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );
    print(token);
    print(taskID);
    print(response.body);

    if (response.statusCode == 204) {
      fetchTasks(projectsId);
      Get.snackbar("Success", "Task is deleted");
    } else {
      Get.snackbar('Error', 'Failed to load tasks');
    }

    isLoading.value = false;
  }

    Future<void> fetchComments(int taskId) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');

      final response = await http.get(
        Uri.parse('https://app.asqa-tasko.com/api/v1/tasks/$taskId/comments'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        var responseData = json.decode(response.body);
        var comments = (responseData as List)
            .map((json) => CommentModel.fromJson(json))
            .toList();

        int index = tasks.indexWhere((task) => task.taskID == taskId);
        if (index != -1) {
          tasks[index].comments = comments;
          update();
        }
      } else {
        Get.snackbar('Error', 'Failed to load comments');
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load comments');
    }
  }
  
    Future<void> addComment(int taskId, String content) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');
    String? userId = prefs.getString('user_id');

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

      // Dodavanje novog komentara u task
      int index = tasks.indexWhere((task) => task.taskID == taskId);
      if (index != -1) {
        tasks[index].addComment(newComment);
        update(); // Ažuriranje stanja
        fetchComments(taskId); // Ponovno dohvaćanje komentara
        Get.snackbar('Success', 'Comment added successfully');
      }
    } else {
      Get.snackbar('Error', 'Failed to add comment');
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
      print('Ispis podataka: $responseData'); // Dodavanje ispisa podataka

      var updatedTask = TaskModel.fromJson(responseData['data']);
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
      {int? assigneeId}) async {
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
      }),
    );

    print('Status Code: ${response.statusCode}');
    print('Response Body: ${response.body}');

    if (response.statusCode == 201) {
      var responseData = json.decode(response.body);
      var updatedTask = TaskModel.fromJson(responseData['data']);
      int index = tasks.indexWhere((task) => task.taskID == taskId);
      if (index != -1) {
        tasks[index] = updatedTask;
        update();
        Get.snackbar('Success', 'Task updated successfully');
      }
    } else {
      Get.snackbar('Error', 'Failed to update task');
    }

    isLoading.value = false;
  }
}
