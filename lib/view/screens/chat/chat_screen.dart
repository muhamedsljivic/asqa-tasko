import 'package:task_management_app/controller/chat_controller/chat_controller.dart';
import 'package:task_management_app/constant/app_colors.dart';
import 'package:task_management_app/constant/app_images.dart';
import 'package:task_management_app/view/widget/my_text.dart';
import 'package:task_management_app/view/widget/send_fields.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'chat_head.dart';

// ignore: must_be_immutable
class ChatScreen extends StatelessWidget {
  ChatScreen({
    Key? key,
    this.receiveImage,
    this.receiveName,
    this.online,
  }) : super(key: key);

  // ignore: prefer_typing_uninitialized_variables
  var receiveImage, receiveName;
  bool? online;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ChatController>(
      init: ChatController(),
      builder: (controller) {
        return Scaffold(
          appBar: AppBar(
            toolbarHeight: 80,
            automaticallyImplyLeading: false,
            elevation: 0,
            leadingWidth: 110,
            leading: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.only(
                    left: 15,
                  ),
                  child: GestureDetector(
                    onTap: () => Get.back(),
                    child: Image.asset(
                      kArrowBack,
                      width: 24,
                    ),
                  ),
                ),
                // personProfileImage(
                //   receiveImage,
                //   online!,
                // ),
              ],
            ),
            title: MyText(
              text: '$receiveName',
              weight: FontWeight.w600,
              color: kBlackColor2,
            ),
            actions: [
              Center(
                child: Image.asset(
                  kAudioCallIcon,
                  height: 40,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Center(
                  child: Image.asset(
                    kVideoCallIcon,
                    height: 40,
                  ),
                ),
              ),
            ],
          ),
          body: Stack(
            children: [
              ListView.builder(
                shrinkWrap: true,
                padding:
                    const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
                physics: const BouncingScrollPhysics(),
                itemCount: controller.getDummyMsg.length,
                itemBuilder: (context, index) {
                  var data = controller.getDummyMsg[index];
                  return ChatBubble(
                    msg: data.msg,
                    time: data.time,
                    isSeen: data.isSeen,
                    senderType: data.senderType,
                  );
                },
              ),
              SendField(
                hintText: 'type here...',
              ),
            ],
          ),
        );
      },
    );
  }
}

// ignore: must_be_immutable
class ChatBubble extends StatelessWidget {
  ChatBubble({
    Key? key,
    this.msg,
    this.time,
    this.isSeen,
    this.senderType,
  }) : super(key: key);

  String? msg, time, senderType;
  bool? isSeen;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment:
          senderType == 'receiver' ? Alignment.topLeft : Alignment.topRight,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color: kPrimaryColor,
          borderRadius: BorderRadius.circular(50),
          boxShadow: [
            BoxShadow(
              color: kBlackColor.withOpacity(0.08),
              offset: const Offset(0, 1),
              blurRadius: 4,
            ),
          ],
        ),
        margin: const EdgeInsets.only(bottom: 30),
        child: Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 10.0,
          children: [
            MyText(
              text: '$msg',
            ),
            MyText(
              text: '$time',
              size: 10,
            ),
            isSeen!
                ? Image.asset(
                    kDoubleTick,
                    height: 10,
                  )
                : const SizedBox(),
          ],
        ),
      ),
    );
  }
}
