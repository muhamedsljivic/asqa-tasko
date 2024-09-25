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

      // Retrieve token from SharedPreferences
      final sharedPreferences = await SharedPreferences.getInstance();
      final token = sharedPreferences.getString('token');

      if (token == null) {
        print('Error: Missing authentication token');
        isLoading.value = false;
        return;
      }

      // Fetch projects from API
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

          // Fetch tasks for the project
          await fetchTasksForProject(projectModel);

          // Set the initial progress from API if needed
          // Only update if tasks are empty or not yet set
          if (projectModel.tasks.isEmpty) {
            projectModel.indicatorProgress.value =
                (project['progress'] ?? 0.0).toDouble();
          }

          projects.add(projectModel);
        }

        projects.sort((a, b) =>
            b.updatedAt?.compareTo(a.updatedAt!) ??
            b.createdAt!.compareTo(a.createdAt!));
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
        Uri.parse(
            'https://app.asqa-tasko.com/api/v1/projects/${projectModel.id}/tasks'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        List<dynamic> tasksData = json.decode(response.body)['data'];
        List<TaskModel> tasks =
            tasksData.map((taskJson) => TaskModel.fromJson(taskJson)).toList();

        // Calculate progress based on tasks
        double progress = calculateTaskProgress(tasks);

        // Update project model with tasks and calculated progress
        projectModel.tasks = tasks;
        projectModel.indicatorProgress.value = progress; // Update progress

        print(
            'Project ${projectModel.projectName} has progress: ${projectModel.indicatorProgress.value * 100}%');
      } else {
        print(
            'Error fetching tasks for project ${projectModel.id}: ${response.statusCode}');
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  double calculateTaskProgress(List<TaskModel> tasks) {
    if (tasks.isEmpty) {
      print('No tasks found for the project.');
      return 0.0;
    }

    int completedTasks =
        tasks.where((task) => task.status == "completed").length;

    // Ispisivanje broja zadataka i broja završenih zadataka u konzolu
    print('Total tasks: ${tasks.length}');
    print('Completed tasks: $completedTasks');

    return completedTasks / tasks.length;
  }

  Future<void> fetchProject(int projectID) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');

      if (token == null) {
        print('Error: No token found');
        throw Exception('No token found');
      }

      final url =
          Uri.parse('https://app.asqa-tasko.com/api/v1/projects/$projectID');
      print('Fetching project with ID: $projectID from URL: $url');

      final response = await http.get(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      print('Response status code: ${response.statusCode}');
      print('Response body: ${response.body}');

      if (response.statusCode == 200) {
        Map<String, dynamic> responseData = json.decode(response.body);
        var projectData = responseData['data'];

        projectNameController.text = projectData['project_name'];
        projectDescriptionController.text = projectData['project_desc'];
        selectedStatus.value = projectData['statuses'];

        // Handle assignees
        if (projectData['assignee_to'] != null) {
          assignees.assignAll((projectData['assignee_to'] as List)
              .map((assignee) => User.fromJson(assignee))
              .toList());
              print('Assignees: ${assignees.map((user) => user.name).toList()}');

        }
      } else {
        print(
            'Error: Failed to fetch project with status code ${response.statusCode}');
        throw Exception('Failed to fetch project');
      }
    } catch (e) {
      print('Error: $e');
      throw e;
    }
  }

  Future<bool> addProject(
      String name, String description, List<int> assignee_to) async {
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
        Map<String, dynamic> responseData = json.decode(response.body);

        if (responseData.containsKey('data') && responseData['data'] != null) {
          Map<String, dynamic> data = responseData['data'];
          String projectName = data['project_name'] ?? '';
          String projectDesc = data['project_desc'] ?? '';
          String statuses = data['statuses'] ?? '';
          bool isPublic = data['is_public'] ?? false;
          String bucketStatus = data['bucket_status'] ?? '';
          int userCount = data['user_count'] ?? 0;
          ProjectModel project = ProjectModel(
            projectName: projectName,
            projectDesc: projectDesc,
            statuses: statuses,
            isPublic: isPublic,
            bucketStatus: bucketStatus,
            userCount: userCount,
            indicatorProgress: (data['progress'] != null ? (data['progress'] as num).toDouble() : 0.0).obs,

          );

          projects.add(project);
          fetchProjects();
          return true;
        } else {
          print('Error: Invalid response data');
          return false;
        }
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

  Future<void> updateProject(int projectID, String name, String description,
      String status, List<int> assignee_to) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');
      print(token);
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

      print('Response status code: ${response.statusCode}');
      print('Response body: ${response.body}');

      if (response.statusCode == 202) {
        fetchProjects();

        Get.back();
        Get.snackbar('Success', 'Project updated successfully');
      } else {
        print(
            'Error: Failed to update project with status code ${response.statusCode}');
        throw Exception('Failed to update project');
      }
    } catch (e) {
      print('Error: $e');
      throw e;
    }
  }

  Future<void> updateProjectProgress(int projectId) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    final response = await http.post(
      Uri.parse(
          'https://app.asqa-tasko.com/api/v1/projects/$projectId/update-progress'),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      print('Project progress updated successfully');
    } else {
      print(
          'Failed to update project progress. Status code: ${response.statusCode}');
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
      fetchProjects(); // Refresh projects list after deleting project
    } else {
      Get.snackbar('Error', 'Failed to delete project');
    }

    isLoading.value = false;
  }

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

  List<ProjectModel> get getProjects => projects.toList();

  List<User> get assignedUsers => assignees;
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
        profilePicture: json['profile_picture'] ?? '');
  }
}
