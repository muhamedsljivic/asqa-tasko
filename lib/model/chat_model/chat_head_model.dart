//Dummy Model for chat head
class ChatHeadModel {
  ChatHeadModel({
    this.profileImage,
    this.name,
    this.msg,
    this.time,
    this.unreadMsg,
    this.online,
  });

  // ignore: prefer_typing_uninitialized_variables
  var profileImage, name, msg, time;
  bool? online, unreadMsg;
}
