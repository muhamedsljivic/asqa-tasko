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
  final String? email;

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
    this.email,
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
    String? email,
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
      email: email ?? this.email,
    );
  }

  factory ChatHeadModel.fromJson(Map<String, dynamic> json) {
    return ChatHeadModel(
      userID: json['user_id'], // Provjerite da li je ovo pravilno mapiranje
      connectionID: json['connection_id'], // Dodano connectionID
      profileImage: json['profile_picture'],
      name: json['name'],
      lastName: json['last_name'],
      msg: json['msg'],
      time: json['time'],
      online: json['online'],
      unreadMsg: json['unreadMsg'],
      connectionStatus: json['connectionStatus'],
      email: json['email'],
    );
  }
}
