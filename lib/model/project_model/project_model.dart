import 'dart:developer';
import 'package:task_management_app/controller/project_controller/project_controller.dart';
import 'package:task_management_app/model/task_model/task_model.dart';

class ProjectModel {
  final int? id;
  final String projectName;
  final String projectDesc;
  final String? statuses;
  final List<User> assignees;
  double indicatorProgress; // Uklonjen `final`
  final bool? isPublic;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final DateTime? deletedAt;
  final String? bucketStatus;
  List<TaskModel> tasks; // Uklonjen `final`
  final int userCount;
  final int? ownerID;

  ProjectModel({
    this.id,
    required this.projectName,
    required this.projectDesc,
    this.ownerID,
    this.statuses,
    this.assignees = const [],
    this.indicatorProgress = 0.0,
    this.isPublic,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.bucketStatus,
    this.tasks = const [],
    required this.userCount,
  });

  factory ProjectModel.fromJson(Map<String, dynamic> json) {
    List<User> assignees = [];
    if (json['assignees'] != null && json['assignees'] is List) {
      for (var assignee in json['assignees']) {
        print("TASKS ${assignee}");
        assignees.add(User.fromJson(assignee));
      }
    }

    List<TaskModel> tasks = [];
    if (json['tasks'] != null && json['tasks'] is List) {
      tasks = (json['tasks'] as List)
          .map((taskJson) => TaskModel.fromJson(taskJson))
          .toList();
    }

    return ProjectModel(
      id: json['id'] ?? 0,
      projectName:
          json['project_name'] ?? 'Unknown', // Proverite da li je `null`
      projectDesc:
          json['project_desc'] ?? 'No description', // Proverite da li je `null`
      statuses: json['statuses'], // Ako može biti `null`
      assignees: assignees,
      indicatorProgress:
          json['indicator_progress'] ?? 0.0, // Proverite da li je `null`
      isPublic: json['is_public'] == 'yes',
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'])
          : null,
      deletedAt: json['deleted_at'] != null
          ? DateTime.parse(json['deleted_at'])
          : null,
      bucketStatus: json['bucket_status'], // Ako može biti `null`
      tasks: tasks,
      userCount: json['user_count'] ?? 0,
      ownerID: json['owner_id'], // Ako može biti `null`
    );
  }

  static double calculateTaskProgress(List<TaskModel> tasks) {
    if (tasks.isEmpty) {
      log('No tasks found for the project.');
      return 0.0;
    }

    int completedTasks =
        tasks.where((task) => task.status == "completed").length;

    // Loguj broj zadataka i broj završenih zadataka
    log('Total tasks: ${tasks.length}');
    log('Completed tasks: $completedTasks');

    return completedTasks / tasks.length;
  }
}
