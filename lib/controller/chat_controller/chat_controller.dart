import 'package:task_management_app/model/chat_model/chat_model.dart';
import 'package:get/get.dart';

class ChatController extends GetxController {
  List<ChatModel> dummyMsg = [
    ChatModel(
      msg: 'Hi !!! How are you?',
      time: '10:02 p.m',
      isSeen: false,
      senderType: 'receiver',
    ),
    ChatModel(
      msg: 'Fine. How about you?',
      time: '10:02 p.m',
      isSeen: true,
      senderType: 'you',
    ),
    ChatModel(
      msg: 'Fine.',
      time: '10:02 p.m',
      isSeen: false,
      senderType: 'receiver',
    ),
    ChatModel(
      msg: 'Did you complete task?',
      time: '10:03 p.m',
      isSeen: true,
      senderType: 'sender',
    ),
    ChatModel(
      msg: 'Yeah',
      time: '10:03 p.m',
      isSeen: false,
      senderType: 'receiver',
    ),
  ];

  List<ChatModel> get getDummyMsg => dummyMsg;
}
