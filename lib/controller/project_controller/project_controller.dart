import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'dart:async';
import 'package:task_management_app/model/project_model/project_model.dart';
import 'package:task_management_app/model/task_model/task_model.dart';

class ProjectController extends GetxController {
  var projectNameController = TextEditingController();
  var projectDescriptionController = TextEditingController();
  var selectedStatus = RxString('');
  var projects = <ProjectModel>[].obs;
  var isLoading = false.obs;
  var assignees = <User>[].obs;
  Timer? _timer;
  int? projectOwnerId;

  @override
  void onInit() {
    super.onInit();
    fetchProjects();
    startAutoRefresh();
    
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }

  void startAutoRefresh() {
    _timer = Timer.periodic(Duration(minutes: 5), (timer) {
      fetchProjects();
    });
  }

  Future<void> fetchProjects() async {
    try {
      isLoading.value = true;

      final sharedPreferences = await SharedPreferences.getInstance();
      final token = sharedPreferences.getString('token');

      if (token == null) {
        print('Error: Missing authentication token');
        isLoading.value = false;
        return;
      }

      final response = await http.get(
        Uri.parse('https://app.asqa-tasko.com/api/v1/projects?limit=10'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final responseData = json.decode(response.body) as Map<String, dynamic>;

        if (!responseData.containsKey('data') || responseData['data'] == null) {
          print('Error: Invalid response data format');
          return;
        }

        final projectsData = responseData['data'] as List<dynamic>;
        projects.clear();

        for (final project in projectsData) {
          if (project == null) continue;

          final projectModel = ProjectModel.fromJson(project);
          await fetchTasksForProject(projectModel);
          await updateProjectStatus(projectModel);

          projects.add(projectModel);
        }

        projects.sort((a, b) => b.updatedAt?.compareTo(a.updatedAt!) ?? b.createdAt!.compareTo(a.createdAt!));
      } else {
        print('Error fetching projects: Status code ${response.statusCode}');
      }
    } catch (error) {
      print('Error fetching projects: $error');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchTasksForProject(ProjectModel projectModel) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');

      if (token == null) {
        print('Error: No token found');
        return;
      }

      final response = await http.get(
        Uri.parse('https://app.asqa-tasko.com/api/v1/projects/${projectModel.id}/tasks'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        List<dynamic> tasksData = json.decode(response.body)['data'];
        List<TaskModel> tasks = tasksData.map((taskJson) => TaskModel.fromJson(taskJson)).toList();

        double progress = calculateTaskProgress(tasks);

        projectModel.tasks = tasks;
        projectModel.indicatorProgress.value = progress;

      } else {
        print('Error fetching tasks for project ${projectModel.id}: ${response.statusCode}');
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  double calculateTaskProgress(List<TaskModel> tasks) {
    if (tasks.isEmpty) {
      return 0.0;
    }

    int completedTasks = tasks.where((task) => task.status == "completed").length;
    return completedTasks / tasks.length;
  }

Future<void> updateProjectStatus(ProjectModel projectModel) async {
  try {
    print('Calling updateProjectStatus for project: ${projectModel.projectName}');
    int completedTasks = projectModel.tasks.where((task) => task.status == "completed").length;
    int inProgressTasks = projectModel.tasks.where((task) => task.status == "in_progress").length;

    String newStatus = 'starting';

    print('Completed tasks: $completedTasks, In progress tasks: $inProgressTasks, Total tasks: ${projectModel.tasks.length}');

    if (completedTasks == projectModel.tasks.length) {
      newStatus = 'completed';
    } else if (inProgressTasks > 0) {
      newStatus = 'in_progress';
    }

    // Koristimo `.value` za pristup `RxString`
   if (projectModel.statuses != newStatus) {
  projectModel.statuses = newStatus;
}

  } catch (e) {
    print('Error updating project status: $e');
  }
}




  Future<void> updateProject(int projectID, String name, String description, String status, List<int> assignee_to) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');
      if (token == null) {
        print('Error: No token found');
        throw Exception('No token found');
      }

      final response = await http.put(
        Uri.parse('https://app.asqa-tasko.com/api/v1/projects/$projectID'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: json.encode({
          'project_name': name,
          'project_desc': description,
          'statuses': status,
          'assigneeTo': assignee_to,
        }),
      );

      if (response.statusCode == 202) {
        fetchProjects();
        Get.back();
        Get.snackbar('Success', 'Project updated successfully');
      } else {
        print('Error: Failed to update project with status code ${response.statusCode}');
        throw Exception('Failed to update project');
      }
    } catch (e) {
      print('Error: $e');
      throw e;
    }
  }

  // Metoda za dodavanje novog projekta
  Future<bool> addProject(String name, String description, List<int> assignee_to) async {
    try {
      isLoading.value = true;

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');

      final response = await http.post(
        Uri.parse('https://app.asqa-tasko.com/api/v1/projects'),
        headers: {
          "Accept": "application/json",
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: json.encode({
          "project_name": name,
          "project_desc": description,
          "statuses": "starting",
          "assignee_to": assignee_to,
        }),
      );

      if (response.statusCode == 201) {
        fetchProjects();
        return true;
      } else {
        Get.snackbar('Error', 'Failed to add project');
        return false;
      }
    } catch (error) {
      print('Error adding project: $error');
      Get.snackbar('Error', 'Failed to add project');
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchProject(int projectID) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');

      if (token == null) {
        throw Exception('No token found');
      }

      final url = Uri.parse('https://app.asqa-tasko.com/api/v1/projects/$projectID');
      final response = await http.get(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        Map<String, dynamic> responseData = json.decode(response.body);
        var projectData = responseData['data'];

        projectNameController.text = projectData['project_name'];
        projectDescriptionController.text = projectData['project_desc'];
        selectedStatus.value = projectData['statuses'];

        if (projectData['assignee_to'] != null) {
          assignees.assignAll((projectData['assignee_to'] as List).map((assignee) => User.fromJson(assignee)).toList());
        }
      } else {
        throw Exception('Failed to fetch project');
      }
    } catch (e) {
      throw e;
    }
  }

  Future<void> deleteProject(int id) async {
    isLoading.value = true;

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    final response = await http.delete(
      Uri.parse('https://app.asqa-tasko.com/api/v1/projects/$id'),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );

    if (response.statusCode == 204) {
      fetchProjects();
    } else {
      Get.snackbar('Error', 'Failed to delete project');
    }

    isLoading.value = false;
  }

  List<ProjectModel> get getProjects => projects.toList();
  List<User> get assignedUsers => assignees;

  String getReadableStatus(String status) {
    switch (status) {
      case 'new':
      case 'starting':
        return 'Starting';
      case 'in_progress':
        return 'In Progress';
      case 'completed':
        return 'Completed';
      default:
        return status;
    }
  }
}

class User {
  final int id;
  final String name;
  final String? lastName;
  final String email;
  final String profilePicture;

  User({
    required this.id,
    required this.name,
    this.lastName,
    required this.email,
    required this.profilePicture,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      lastName: json['last_name'],
      email: json['email'],
      profilePicture: json['profile_picture'] ?? '',
    );
  }
}
