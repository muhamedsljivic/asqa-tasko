import 'package:task_management_app/model/chat_model/chat_head_model.dart';
import 'package:get/get.dart';

class ChatHeadController extends GetxController {
  List<ChatHeadModel> dummyChats = [
    ChatHeadModel(
      profileImage: 'assets/images/dummy_chat/halil.jpg',
      name: 'Halil',
      msg: 'Hi !!!',
      time: '1 minute ago',
      online: true,
      unreadMsg: true,
    ),
    ChatHeadModel(
      profileImage: 'assets/images/dummy_chat/ademir.jpg',
      name: 'Ademir',
      msg: 'Nice to meet you!!!',
      time: '1 minute ago',
      online: true,
      unreadMsg: false,
    ),
    ChatHeadModel(
      profileImage: 'assets/images/dummy_chat/amer.jpg',
      name: 'Amer',
      msg: 'I am from USA, What about ?',
      time: '3 minutes ago',
      online: false,
      unreadMsg: false,
    ),
  ];

  List<ChatHeadModel> get getDummyChats => dummyChats;
}
