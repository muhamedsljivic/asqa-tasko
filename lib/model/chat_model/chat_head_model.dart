//Dummy Model for chat head
class ChatHeadModel {
  ChatHeadModel({
    this.profileImage,
    this.name,
    this.lastName,
    this.msg,
    this.time,
    this.unreadMsg,
    this.online,
    this.userID,
  });

  // ignore: prefer_typing_uninitialized_variables
  var profileImage, name, lastName, msg, time, userID;
  bool? online, unreadMsg;
}
