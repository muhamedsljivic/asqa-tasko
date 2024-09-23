import 'package:task_management_app/controller/notification_controller/notification_controller.dart';
import 'package:task_management_app/view/widget/custom_app_bar.dart';
import 'package:task_management_app/view/widget/notification_tiles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart'; // Dodajte intl paket

class ENotifications extends StatelessWidget {
  const ENotifications({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<NotificationController>(
      init: NotificationController(),
      builder: (controller) {
        return Scaffold(
          appBar: const CustomAppBarWithLogo(),
          body: Obx(() {
            print('isLoading: ${controller.isLoading.value}');
            print('notifications length: ${controller.notifications.length}');
            return controller.isLoading.value
                ? Center(child: CircularProgressIndicator())
                : controller.notifications.isEmpty
                    ? Center(child: Text('No notifications'))
                    : ListView.builder(
                        shrinkWrap: true,
                        padding: const EdgeInsets.only(
                          left: 15,
                          right: 15,
                          bottom: 60,
                          top: 20,
                        ),
                        physics: const BouncingScrollPhysics(),
                        itemCount: controller.notifications.length,
                        itemBuilder: (context, index) {
                          var data = controller.notifications[index];

                          // Formatiranje vremena koristeći DateFormat iz intl paketa
                          String formattedTime = DateFormat('yyyy-MM-dd HH:mm').format(data.createdAt);

                          return NotificationTiles(
                            id: data.id,
                            msg: data.data['message'] ?? 'No message',
                            time: formattedTime, // Prikazivanje formatiranog vremena
                            requestToJoin: data.data['requestToJoin'] ?? false,
                            type: data.type,
                            connectionId: data.connectionId,
                          );
                        },
                      );
          }),
        );
      },
    );
  }
}
