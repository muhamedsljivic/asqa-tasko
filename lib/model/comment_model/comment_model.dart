class CommentModel {
  final int id;
  final String content;
  final int taskId;
  final int userId;
  final String createdAt;
  final String updatedAt;
  final UserModel user;

  CommentModel({
    required this.id,
    required this.content,
    required this.taskId,
    required this.userId,
    required this.createdAt,
    required this.updatedAt,
    required this.user,
  });

  factory CommentModel.fromJson(Map<String, dynamic> json) {
    return CommentModel(
      id: json['id'],
      content: json['content'],
      taskId: json['taskid_id'],
      userId: json['userid_id'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      user: UserModel.fromJson(json['userid']),
    );
  }
}

class UserModel {
  final int id;
  final String name;
  final String email;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
    );
  }
}
