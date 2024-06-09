import 'package:task_management_app/model/task_model/task_model.dart';

class ProjectModel {
  final int? id;
  final String projectName;
  final String projectDesc;
  final String statuses;
  final List<String> assignees;
  final double indicatorProgress;
  final bool isPublic;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final DateTime? deletedAt;
  final String bucketStatus;
  final List<TaskModel> tasks; // Dodano za zadatke

  ProjectModel({
    this.id,
    required this.projectName,
    required this.projectDesc,
    required this.statuses,
    this.assignees = const [],
    this.indicatorProgress = 0.0,
    required this.isPublic,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    required this.bucketStatus,
    this.tasks = const [], // Inicijalizacija praznom listom
  });
  factory ProjectModel.fromJson(Map<String, dynamic> json) {
    List<String> assignees = [];
    if (json['assignee_to'] != null && json['assignee_to'] is List) {
      for (var assignee in json['assignee_to']) {
        assignees.add(assignee['name'] + ' ' + (assignee['last_name'] ?? ''));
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
      projectName: json['project_name'],
      projectDesc: json['project_desc'],
      statuses: json['statuses'],
      assignees: assignees,
      indicatorProgress: json['indicator_progress'] ?? 0.0,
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
    );
  }
}
