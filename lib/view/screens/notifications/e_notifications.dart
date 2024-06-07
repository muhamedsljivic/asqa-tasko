import 'package:task_management_app/controller/notification_controller/notification_controller.dart';
import 'package:task_management_app/view/widget/custom_app_bar.dart';
import 'package:task_management_app/view/widget/notification_tiles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ENotifications extends StatelessWidget {
  const ENotifications({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<NotificationController>(
      init: NotificationController(),
      builder: (controller) {
        return Scaffold(
          appBar:  const CustomAppBarWithLogo(
          ),
          body: ListView.builder(
            shrinkWrap: true,
            padding: const EdgeInsets.only(
              left: 15,
              right: 15,
              bottom: 60,
              top: 20,
            ),
            physics: const BouncingScrollPhysics(),
            itemCount: controller.getDummyEmployeeNotifications.length,
            itemBuilder: (context, index) {
              var data = controller.getDummyEmployeeNotifications[index];
              return NotificationTiles(
                msg: data.msg,
                time: data.time,
                requestToJoin: data.requestToJoin,
              );
            },
          ),
        );
      },
    );
  }
}
