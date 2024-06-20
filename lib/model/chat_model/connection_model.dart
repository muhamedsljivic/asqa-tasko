class ConnectionModel {
  final int id;
  final int userID;
  final int connectionID;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;

  ConnectionModel({
    required this.id,
    required this.userID,
    required this.connectionID,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ConnectionModel.fromJson(Map<String, dynamic> json) {
    return ConnectionModel(
      id: json['id'],
      userID: json['user_id'],
      connectionID: json['connection_id'],
      status: json['status'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }
}
