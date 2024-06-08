import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'dart:async';

import 'package:task_management_app/model/project_model/project_model.dart';

class ProjectController extends GetxController {
  var projects = <ProjectModel>[].obs;
  var isLoading = false.obs;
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

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');

      if (token == null) {
        print('Error: No token found');
        isLoading.value = false;
        return;
      }

      final response = await http.get(
        Uri.parse('https://app.asqa-tasko.com/api/v1/projects'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        Map<String, dynamic> responseData = json.decode(response.body);

        if (responseData.containsKey('data') && responseData['data'] != null) {
          List<dynamic> projectsData = responseData['data'];

          projects.clear();
          for (var project in projectsData) {
            projects.add(ProjectModel.fromJson(project));
          }
        } else {
          print('Error: Invalid response data');
        }
      } else {
        print(
            'Error: Failed to fetch projects with status code ${response.statusCode}');
      }
    } catch (e) {
      print('Error: $e');
    } finally {
      // Ensure isLoading is set to false when the operation completes
      isLoading.value = false;
    }
  }

  Future<void> addProject(String name, String description, String status,
      bool isPublic, String bucketStatus) async {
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
        body: json.encode({"project_name": name, "project_desc": "desc"}),
      );
      print(response.body);
      print(response.statusCode);
      print(token);

      if (response.statusCode == 201) {
        Map<String, dynamic> responseData = json.decode(response.body);

        if (responseData.containsKey('data') && responseData['data'] != null) {
          Map<String, dynamic> data = responseData['data'];

          String projectName = data['project_name'] ?? '';
          String projectDesc = data['project_desc'] ?? '';
          String statuses = data['stasuses'] ?? '';
          bool isPublic = data['is_public'] ?? false;
          String bucketStasus = data['bucket_status'] ?? '';

          ProjectModel project = ProjectModel(
              projectName: projectName,
              projectDesc: projectDesc,
              statuses: statuses,
              isPublic: isPublic,
              bucketStatus: bucketStasus);

          projects.add(project);
        } else {
          print('Error: Invalid response data');
        }
      } else {
        Get.snackbar('Error', 'Failed to add project');
      }

      isLoading.value = false;
    } catch (error) {
      print('Error adding project: $error');
      Get.snackbar('Error', 'Failed to add project');
      isLoading.value = false;
    }
  }

  Future<void> updateProject(int id, String name) async {
    isLoading.value = true;

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    final response = await http.put(
      Uri.parse('https://app.asqa-tasko.com/api/v1/projects/$id'),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
      body: json.encode({'name': name}),
    );

    if (response.statusCode == 202) {
      fetchProjects(); // Refresh projects list after updating project
    } else {
      Get.snackbar('Error', 'Failed to update project');
    }

    isLoading.value = false;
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

  List<ProjectModel> get getProjects => projects.toList();
}
