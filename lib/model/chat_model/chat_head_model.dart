class ChatHeadModel {
  final int userID;
  final int connectionID; // Dodano connectionID
  final String? profileImage;
  final String name;
  final String? lastName;
  final String? msg;
  final String? time;
  final bool? online;
  final bool? unreadMsg;
  String? connectionStatus;
  final List<Map<String, dynamic>>? connections;
  final String? email; // Dodano

  ChatHeadModel({
    required this.userID,
    required this.connectionID, // Dodano connectionID
    this.profileImage,
    required this.name,
    this.lastName,
    this.msg,
    this.time,
    this.online,
    this.unreadMsg,
    this.connectionStatus,
    this.connections,
    this.email, // Dodano
  });

  ChatHeadModel copyWith({
    int? userID,
    int? connectionID, // Dodano connectionID
    String? profileImage,
    String? name,
    String? lastName,
    String? msg,
    String? time,
    bool? online,
    bool? unreadMsg,
    String? connectionStatus,
    String? email, // Dodano
    List<Map<String, dynamic>>? connections,
  }) {
    return ChatHeadModel(
      userID: userID ?? this.userID,
      connectionID: connectionID ?? this.connectionID, // Dodano connectionID
      profileImage: profileImage ?? this.profileImage,
      name: name ?? this.name,
      lastName: lastName ?? this.lastName,
      msg: msg ?? this.msg,
      time: time ?? this.time,
      online: online ?? this.online,
      unreadMsg: unreadMsg ?? this.unreadMsg,
      connectionStatus: connectionStatus ?? this.connectionStatus,
      email: email ?? this.email, // Dodano
      connections: connections ?? this.connections,
    );
  }

  factory ChatHeadModel.fromJson(Map<String, dynamic> json) {
    return ChatHeadModel(
      userID: json['user_id'], // ID korisnika povezanog sa konekcijom
      connectionID: json['id'], // ID same konekcije
      profileImage: json['profile_picture'],
      name: json['name'],
      lastName: json['last_name'],
      msg: json['msg'],
      time: json['time'],
      online: json['online'],
      unreadMsg: json['unreadMsg'],
      connectionStatus: json['connectionStatus'],
      email: json['email'], // Dodano
      connections:
          List<Map<String, dynamic>>.from(json['connections']), // Add this line
    );
  }

  // Map<String, dynamic>? findConnection(int currentUserId, int connectionId) {
  //   return connections?.firstWhere(
  //     (connection) =>
  //         connection['user_id'] == currentUserId &&
  //         connection['connection_id'] == connectionId,
  //   );
  // }
}
