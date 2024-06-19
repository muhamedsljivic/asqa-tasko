import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_management_app/controller/notification_controller/notification_controller.dart';
import 'package:task_management_app/constant/app_colors.dart';
import 'package:task_management_app/constant/app_images.dart';
import 'package:task_management_app/constant/app_styling.dart';
import 'package:task_management_app/model/notification_model/notification_model.dart';
import 'package:task_management_app/view/screens/company/task_dash_board/task_dash_board.dart';

import 'my_button.dart';
import 'my_text.dart';

class NotificationTiles extends StatelessWidget {
  final int id;
  final String? msg;
  final String? time;
  final bool? requestToJoin;
  final PublicProfileModel? user;

  NotificationTiles({
    Key? key,
    required this.id,
    this.msg,
    this.time,
    this.requestToJoin,
    this.user,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final NotificationController controller = Get.find();
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: MyText(
                  text: msg != null
                      ? msg!.replaceFirst(
                          'user ID $id',
                          user != null ? 'user ${user!.name}' : 'user ID $id')
                      : '',
                  weight: FontWeight.w500,
                  paddingRight: 10,
                ),
              ),
              GestureDetector(
                onTap: () {
                  controller.markAsRead(id);
                },
                child: Image.asset(
                  kCloseIcon,
                  height: 22,
                ),
              ),
            ],
          ),
          if (requestToJoin == true)
            Column(
              children: [
                const SizedBox(
                  height: 10,
                ),
                Row(
                  children: [
                    Expanded(
                      child: MyButton(
                        onPressed: () {},
                        height: 42,
                        text: 'Accept',
                        textSize: 14,
                        weight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(
                      width: 15,
                    ),
                    Expanded(
                      child: Container(
                        height: 42,
                        decoration: BoxDecoration(
                          borderRadius: RadiusHandler.radius10,
                          border: Border.all(
                            color: kBorderColor,
                            width: 1.0,
                          ),
                        ),
                        child: Center(
                          child: MyText(
                            text: 'Cancel',
                            color: kSecondaryColor,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                MyText(
                  text: time ?? '',
                  size: 12,
                  color: kDarkPurpleColor,
                ),
                if (requestToJoin == true)
                  GestureDetector(
                    onTap: () => Get.to(
                      () => TaskDashBoard(
                        projectTitle: 'Create a App Design',
                        urgentProject: true,
                        projectProgress: 10,
                        indicatorProgress: 0.1,
                        haveRequestToJoin: true,
                      ),
                    ),
                    child: MyText(
                      text: 'View Details',
                      size: 12,
                      color: kDarkPurpleColor,
                    ),
                  ),
              ],
            ),
          ),
          Container(
            height: 1,
            color: kLightPurpleColor2,
            width: Get.width,
          ),
        ],
      ),
    );
  }
}
