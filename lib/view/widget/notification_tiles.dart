import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_management_app/controller/notification_controller/notification_controller.dart';
import 'package:task_management_app/constant/app_colors.dart';
import 'package:task_management_app/constant/app_images.dart';
import 'package:task_management_app/constant/app_styling.dart';

import 'my_text.dart';

class NotificationTiles extends StatelessWidget {
  final int id;
  final String? msg;
  final String? time;
  final bool? requestToJoin;
  final String? type;
  final int? connectionId; // Dodano

  NotificationTiles({
    Key? key,
    required this.id,
    this.msg,
    this.time,
    this.requestToJoin,
    this.type,
    this.connectionId, // Dodano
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
                  text: msg ?? '',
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
          if (type == 'connection_request') ...[
            const SizedBox(
              height: 10,
            ),
            // Row(
            //   children: [
            //     Expanded(
            //       child: Container(
            //         height: 42,
            //         decoration: BoxDecoration(
            //           color: kBorderColor,
            //           borderRadius: RadiusHandler.radius10,
            //           border: Border.all(
            //             color: kBorderColor,
            //             width: 1.0,
            //           ),
            //         ),
            //         child: Center(
            //           child: GestureDetector(
            //             onTap: () {
            //               if (connectionId != null) {
            //                 controller.acceptRequest(connectionId!);
            //               } else {
            //                 Get.snackbar('Error', 'Connection ID not found');
            //               }
            //             },
            //             child: MyText(
            //               text: 'Accept',
            //               color: Colors.white,
            //             ),
            //           ),
            //         ),
            //       ),
            //     ),
            //     const SizedBox(
            //       width: 15,
            //     ),
            //     Expanded(
            //       child: Container(
            //         height: 42,
            //         decoration: BoxDecoration(
            //           borderRadius: RadiusHandler.radius10,
            //           border: Border.all(
            //             color: kBorderColor,
            //             width: 1.0,
            //           ),
            //         ),
            //         child: Center(
            //           child: GestureDetector(
            //             onTap: () {
            //               if (connectionId != null) {
            //                 controller.declineRequest(connectionId!);
            //               } else {
            //                 Get.snackbar('Error', 'Connection ID not found');
            //               }
            //             },
            //             child: MyText(
            //               text: 'Decline',
            //               color: kSecondaryColor,
            //             ),
            //           ),
            //         ),
            //       ),
            //     ),
            //   ],
            // ),
          ],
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
