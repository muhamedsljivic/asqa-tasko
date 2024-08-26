import 'package:task_management_app/controller/notification_controller/notification_controller.dart';
import 'package:task_management_app/view/screens/chat/chat_head.dart';
import 'package:task_management_app/view/screens/company/c_home/c_home.dart';
import 'package:task_management_app/view/screens/company/tasks/add_task/add_task.dart';
import 'package:task_management_app/view/screens/company/tasks/tasks.dart';
import 'package:task_management_app/constant/app_colors.dart';
import 'package:task_management_app/constant/app_images.dart';
import 'package:task_management_app/view/screens/employee/e_home/e_home.dart';
import 'package:task_management_app/view/screens/notifications/e_notifications.dart';
import 'package:task_management_app/view/screens/profile/e_profile.dart';
import 'package:task_management_app/view/widget/my_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

// ignore: must_be_immutable
class BottomNavBar extends StatefulWidget {
  BottomNavBar({
    Key? key,
    this.userType,
  }) : super(key: key);

  String? userType;

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  var currentIndex = 0;
  final List<Widget> employeeScreens = const [
    EHome(),
    ENotifications(),
    Tasks(),
    ChatHead(),
    EProfile(),
  ];
  final List<Widget> companyScreen = const [
    CHome(),
    SizedBox(),
    ChatHead(),
    Tasks(),
  ];

  final NotificationController notificationController =
      Get.put(NotificationController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      extendBodyBehindAppBar: true,
      extendBody: true,
      floatingActionButton: InkWell(
        onTap: () async {
          final result = await Get.to(() => AddTask());
          if (result == 'project_created') {
            setState(() {
              currentIndex = 0; // Navigate to EHome
            });
          }
        },
        child: Container(
          height: 50,
          width: 50,
          decoration: BoxDecoration(
            color: kSecondaryColor,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                spreadRadius: 0,
                blurRadius: 16,
                offset: const Offset(0, 0),
                color: kSecondaryColor.withOpacity(0.2),
              ),
            ],
          ),
          child: Center(
            child: widget.userType == 'company'
                ? const Icon(
                    Icons.add,
                    size: 30,
                    color: kPrimaryColor,
                  )
                : Image.asset(
                    kTaskIcon,
                    height: 20,
                  ),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      body: IndexedStack(
        index: currentIndex,
        children:
            widget.userType == 'company' ? companyScreen : employeeScreens,
      ),
      bottomNavigationBar: BottomAppBar(
        elevation: 5,
        clipBehavior: Clip.antiAlias,
        shape: const CircularNotchedRectangle(),
        notchMargin: 8.0,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          height: 70,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              BottomNavBarItem(
                icon: kHomeIcon,
                label: 'Home',
                isSelected: currentIndex == 0,
                onTap: () {
                  setState(() {
                    currentIndex = 0;
                  });
                },
              ),
              Obx(() {
                return BottomNavBarItem(
                  icon: notificationController.hasUnreadNotifications.value
                      ? kNotificationUnreadIcon
                      : kNotificationIcon,
                  label: 'Notifications',
                  isSelected: currentIndex == 1,
                  onTap: () {
                    setState(() {
                      currentIndex = 1;
                    });
                  },
                );
              }),
              Container(),
              BottomNavBarItem(
                icon: kMessageIcon,
                label: 'Connections',
                isSelected: currentIndex == 3,
                onTap: () {
                  setState(() {
                    currentIndex = 3;
                  });
                },
              ),
              BottomNavBarItem(
                icon: widget.userType == 'company' ? kTaskIcon : kProfileIcon,
                label: widget.userType == 'company' ? 'Task' : 'Profile',
                isSelected: currentIndex == 4,
                onTap: () {
                  setState(() {
                    currentIndex = 4;
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ignore: must_be_immutable
class BottomNavBarItem extends StatelessWidget {
  String? icon, label;
  bool? isSelected;
  VoidCallback? onTap;

  BottomNavBarItem({
    Key? key,
    this.icon,
    this.label,
    this.isSelected,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        color: Colors.transparent,
        height: 40,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Image.asset(
              '$icon',
              height: 18,
              color: isSelected! ? kSecondaryColor : kDarkPurpleColor,
            ),
            MyText(
              text: '$label',
              size: 10,
              color: isSelected! ? kSecondaryColor : kDarkPurpleColor,
            ),
          ],
        ),
      ),
    );
  }
}
