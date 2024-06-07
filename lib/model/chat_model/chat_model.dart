class ChatModel {
  ChatModel({
    this.msg,
    this.time,
    this.isSeen,
    this.senderType,
  });

  String? msg, time, senderType;
  bool? isSeen;
}
