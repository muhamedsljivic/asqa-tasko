import 'package:task_management_app/model/notification_model/notification_model.dart';
import 'package:get/get.dart';

class NotificationController extends GetxController {
  List<NotificationModel> employeeNotifications = [
    NotificationModel(
      msg: 'Create a mobile app has been updated by you',
      time: '10 Jan, 2022 | 10:36 am',
      requestToJoin: false,
    ),
    NotificationModel(
      msg: 'Halil wants to connect with you',
      time: '10 Jan, 2022 | 10:36 am',
      requestToJoin: true,
    ),
  ];

  List<NotificationModel> companyNotifications = [
    NotificationModel(
      msg: 'Create a mobile app has been updated by you',
      time: '10 Jan, 2022 | 10:36 am',
      requestToJoin: false,
    ),
    NotificationModel(
      msg: 'Ademir wants to connect with you',
      time: '10 Jan, 2022 | 10:36 am',
      requestToJoin: true,
    ),
  ];

  List<NotificationModel> get getDummyEmployeeNotifications =>
      employeeNotifications;

  List<NotificationModel> get getDummyCompanyNotifications =>
      companyNotifications;
}
