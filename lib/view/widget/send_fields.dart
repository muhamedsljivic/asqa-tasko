import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_management_app/constant/app_colors.dart';
import 'package:task_management_app/constant/app_images.dart';

class SendField extends StatelessWidget {
  final String? hintText;
  final TextEditingController? sendFieldController;
  final VoidCallback? onSendPressed;
  final int? taskId;

  const SendField({
    Key? key,
    this.taskId,
    this.hintText,
    this.sendFieldController,
    this.onSendPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 13),
        height: 80,
        width: Get.width,
        decoration: BoxDecoration(
          color: kPrimaryColor,
          boxShadow: [
            BoxShadow(
              color: kBlackColor.withOpacity(0.03),
              offset: const Offset(0, -1),
              blurRadius: 6,
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              kAttachFiles,
              height: 18,
            ),
            const SizedBox(
              width: 20,
            ),
            Image.asset(
              kVoiceMsg,
              height: 20,
            ),
            const SizedBox(
              width: 20,
            ),
            Expanded(
              child: TextFormField(
                controller: sendFieldController,
                cursorColor: kSecondaryColor,
                style: const TextStyle(
                  fontSize: 14,
                  color: kBlackColor2,
                ),
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 15),
                  suffixIcon: GestureDetector(
                    onTap: onSendPressed,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          kSendButton,
                          height: 18,
                        ),
                      ],
                    ),
                  ),
                  hintText: hintText,
                  filled: true,
                  fillColor: kPrimaryColor,
                  hintStyle: const TextStyle(
                    fontSize: 14,
                    color: kBlackColor2,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(50),
                    borderSide: BorderSide(
                      color: kSecondaryColor.withOpacity(0.1),
                      width: 1.0,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(50),
                    borderSide: BorderSide(
                      color: kSecondaryColor.withOpacity(0.1),
                      width: 1.0,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
