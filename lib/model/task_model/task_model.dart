import 'package:task_management_app/controller/project_controller/project_controller.dart';

class TaskModel {
  TaskModel({
    required this.name,
    required this.description,
    required this.projectsId,
    required this.taskID,
    required this.status,
    this.dueDate,
    this.priority,
    this.assigneeId, // Dodano polje
    this.assignee,
    this.projectTitle,
    this.urgentProject = false,
    this.timeLeft,
    this.personsWorking,
    this.indicatorProgress = 0.0,
    this.isSelected = false,
    this.comments = const [],
  });

  String name;
  String description;
  int projectsId;
  int taskID;
  DateTime? dueDate;
  String status;
  String? priority;
  int? assigneeId; // Dodano polje
  User? assignee;
  String? projectTitle;
  String? timeLeft;
  int? personsWorking;
  bool urgentProject;
  double indicatorProgress;
  bool isSelected;
  List<CommentModel> comments;

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      name: json['name'],
      description: json['description'],
      dueDate:
          json['due_date'] != null ? DateTime.parse(json['due_date']) : null,
      status: json['status'] ?? 'No status',
      priority: json['priority'],
      assigneeId: json['assignee_to_id'], // Dodano polje
      assignee: json['assignee_to'] != null
          ? User.fromJson(json['assignee_to'])
          : null,
      projectTitle: json['project_title'] ?? '',
      urgentProject: json['urgent_project'] ?? false,
      timeLeft: json['time_left'] ?? '',
      personsWorking: json['persons_working'] ?? 0,
      indicatorProgress: (json['indicator_progress'] ?? 0.0).toDouble(),
      isSelected: false,

      
      projectsId: json['projects_id'] ?? 0,
      taskID: json["id"],


      comments: json['comments'] != null
          ? (json['comments'] as List)
              .map((commentJson) => CommentModel.fromJson(commentJson))
              .toList()
          : [],
    );
  }

  // Dodavanje addComment metode
  void addComment(CommentModel comment) {
    comments.add(comment);
  }
}

class CommentModel {
  int id;
  String content;
  User? user;
  DateTime createdAt;

  CommentModel({
    required this.id,
    required this.content,
    this.user,
    required this.createdAt,
  });

  factory CommentModel.fromJson(Map<String, dynamic> json) {
    print("Error aa ${json['id'].runtimeType}");
    return CommentModel(
      id: json['id'],
      content: json['content'],
      user: json['userid'] != null ? User.fromJson(json['userid']) : null,
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  @override
  String toString() {
    return 'Comment(id: $id, content: $content, user: ${user?.toString() ?? 'null'}, createdAt: $createdAt)';
  }
}
