class TaskModel {
  TaskModel({
    required this.name,
    required this.description,
    required this.projectsId,
    required this.taskID,
    this.dueDate,
    this.status,
    this.priority,
    this.assigneeName,
    this.projectTitle,
    this.urgentProject = false,
    this.timeLeft,
    this.personsWorking,
    this.indicatorProgress = 0.0,
    this.isSelected = false,
  });

  String name;
  String description;
  int projectsId;
  int taskID;
  DateTime? dueDate;
  String? status;
  String? priority;
  String? assigneeName;
  String? projectTitle;
  String? timeLeft;
  int? personsWorking;
  bool urgentProject;
  double indicatorProgress;
  bool isSelected;

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      name: json['name'],
      description: json['description'],
      dueDate:
          json['due_date'] != null ? DateTime.parse(json['due_date']) : null,
      status: json['status'],
      priority: json['priority'],
      assigneeName: json['assignee_to'] != null
          ? json['assignee_to']['name']
          : 'Unassigned',
      projectTitle: json['project_title'] ?? '',
      urgentProject: json['urgent_project'] ?? false,
      timeLeft: json['time_left'] ?? '',
      personsWorking: json['persons_working'] ?? 0,
      indicatorProgress: (json['indicator_progress'] ?? 0.0).toDouble(),
      isSelected: false,
      projectsId: json['projects_id'] ?? 0,
      taskID: json["id"],
    );
  }
}
