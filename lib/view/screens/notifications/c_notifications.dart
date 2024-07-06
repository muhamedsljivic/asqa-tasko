import 'package:task_management_app/controller/notification_controller/notification_controller.dart';
import 'package:task_management_app/view/widget/custom_app_bar.dart';
import 'package:task_management_app/view/widget/notification_tiles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CNotifications extends StatelessWidget {
  const CNotifications({Key? key}) : super(key: key);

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
                ? Center(child: CircularProgressIndicator()) // Prikazuje kružni indikator učitavanja
                : controller.notifications.isEmpty
                    ? Center(child: Text('There are no new notifications'))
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
                          return NotificationTiles(
                            id: data.id, // Dodano za pozivanje markAsRead metode
                            msg: data.data['message'] ?? 'Nema poruke', // Prikazivanje poruke iz data polja
                            time: data.createdAt.toString(), // Prikazivanje vremena kreiranja
                            requestToJoin: data.data['requestToJoin'] ?? false,
                          );
                        },
                      );
          }),
        );
      },
    );
  }
}
