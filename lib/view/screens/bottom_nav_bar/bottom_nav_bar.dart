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
import 'package:badges/badges.dart' as badges;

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
                icon: Image.asset(
                  kHomeIcon,
                  height: 18,
                  color: currentIndex == 0 ? kSecondaryColor : kDarkPurpleColor,
                ),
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
                  icon: badges.Badge(
                    position: badges.BadgePosition.topEnd(top: -12, end: -12),
                    badgeContent: Text(
                      '${notificationController.unreadNotificationCount.value}',
                      style: TextStyle(color: Colors.white, fontSize: 10),
                    ),
                    showBadge:
                        notificationController.unreadNotificationCount.value >
                            0,
                    badgeStyle: badges.BadgeStyle(
                      badgeColor: Colors.red, // Set the badge color here
                    ),
                    child: Image.asset(
                      kNotificationIcon,
                      height: 18,
                      color: currentIndex == 1
                          ? kSecondaryColor
                          : kDarkPurpleColor,
                    ),
                  ),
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
                icon: Image.asset(
                  kMessageIcon,
                  height: 18,
                  color: currentIndex == 3 ? kSecondaryColor : kDarkPurpleColor,
                ),
                label: 'Connections',
                isSelected: currentIndex == 3,
                onTap: () {
                  setState(() {
                    currentIndex = 3;
                  });
                },
              ),
              BottomNavBarItem(
                icon: Image.asset(
                  widget.userType == 'company' ? kTaskIcon : kProfileIcon,
                  height: 18,
                  color: currentIndex == 4 ? kSecondaryColor : kDarkPurpleColor,
                ),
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
  final Widget icon;
  final String label;
  bool? isSelected;
  VoidCallback? onTap;

  BottomNavBarItem({
    Key? key,
    required this.icon,
    required this.label,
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
            icon,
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
