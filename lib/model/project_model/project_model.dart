import 'package:task_management_app/controller/project_controller/project_controller.dart';
import 'package:task_management_app/model/task_model/task_model.dart';

class ProjectModel {
  final int? id;
  final String projectName;
  final String projectDesc;
  final String? statuses;
  final List<User> assignees;
  final double indicatorProgress;
  final bool? isPublic;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final DateTime? deletedAt;
  final String? bucketStatus;
  final List<TaskModel> tasks;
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
        assignees.add(User.fromJson(assignee));
      }
    }

    List<TaskModel> tasks = [];
    if (json['tasks'] != null && json['tasks'] is List) {
      tasks = (json['tasks'] as List)
          .map((taskJson) => TaskModel.fromJson(taskJson))
          .toList();
      print(json);
    }
    return ProjectModel(
      id: json['id'] ?? 0,
      projectName: json['project_name'],
      projectDesc: json['project_desc'],
      statuses: json['statuses'],
      assignees: assignees,
      indicatorProgress: getStatusProgress(json['statuses']),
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
      bucketStatus: json['bucket_status'],
      tasks: tasks,
      userCount: json['user_count'] ?? 0,
      ownerID: json['owner_id'],
    );
  }

  static double getStatusProgress(String? status) {
    switch (status) {
      case 'starting':
        return 0.1;
      case 'in_progress':
        return 0.5;
      case 'completed':
        return 1.0;
      default:
        return 0.0;
    }
  }
}
