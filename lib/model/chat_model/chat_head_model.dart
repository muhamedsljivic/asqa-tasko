class ChatHeadModel {
  final int userID;
  final String? profileImage;
  final String name;
  final String? lastName;
  final String? msg;
  final String? time;
  final bool? online;
  final bool? unreadMsg;
  String? connectionStatus;
  final String? email; // Dodano

  ChatHeadModel({
    required this.userID,
    this.profileImage,
    required this.name,
    this.lastName,
    this.msg,
    this.time,
    this.online,
    this.unreadMsg,
    this.connectionStatus,
    this.email, // Dodano
  });

  ChatHeadModel copyWith({
    int? userID,
    String? profileImage,
    String? name,
    String? lastName,
    String? msg,
    String? time,
    bool? online,
    bool? unreadMsg,
    String? connectionStatus,
    String? email, // Dodano
  }) {
    return ChatHeadModel(
      userID: userID ?? this.userID,
      profileImage: profileImage ?? this.profileImage,
      name: name ?? this.name ?? '',
      lastName: lastName ?? this.lastName,
      msg: msg ?? this.msg,
      time: time ?? this.time,
      online: online ?? this.online,
      unreadMsg: unreadMsg ?? this.unreadMsg,
      connectionStatus: connectionStatus ?? this.connectionStatus,
      email: email ?? this.email, // Dodano
    );
  }

  factory ChatHeadModel.fromJson(Map<String, dynamic> json) {
    return ChatHeadModel(
      userID: json['id'],
      profileImage: json['profile_picture'],
      name: json['name'],
      lastName: json['last_name'],
      msg: json['msg'],
      time: json['time'],
      online: json['online'],
      unreadMsg: json['unreadMsg'],
      connectionStatus: json['connectionStatus'],
      email: json['email'], // Dodano
    );
  }
}
