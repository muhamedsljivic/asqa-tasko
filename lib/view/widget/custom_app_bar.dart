import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_management_app/constant/app_colors.dart';
import 'package:task_management_app/controller/profile_controller/profile_controller.dart';
import 'package:task_management_app/view/widget/claim_reward.dart';
import 'package:task_management_app/view/widget/my_text.dart';
import 'back_button.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;

  CustomAppBar({Key? key, this.title}) : super(key: key);

  @override
  Size get preferredSize => const Size.fromHeight(60);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      centerTitle: true,
      leading: backButton(context),
      title: MyText(
        text: title ?? '',
        weight: FontWeight.w500,
        color: kBlackColor2,
        size: 14,
      ),
    );
  }
}

class CustomAppBarWithLogo extends StatefulWidget
    implements PreferredSizeWidget {
  const CustomAppBarWithLogo({Key? key}) : super(key: key);

  @override
  Size get preferredSize => const Size.fromHeight(60);

  @override
  _CustomAppBarWithLogoState createState() => _CustomAppBarWithLogoState();
}

class _CustomAppBarWithLogoState extends State<CustomAppBarWithLogo> {
  final ProfileController profileController = Get.find<ProfileController>();

  @override
  void initState() {
    super.initState();
    profileController.fetchUserProfile();
  }

  void handleTap() {
    showClaimReward(context);
  }

  @override
  Widget build(BuildContext context) {
    return AppBar(
      centerTitle: true,
      leading: Icon(Icons.abc),
      title: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            onTap: handleTap,
            child: Image.asset(
              'assets/images/hc_icon.png',
              height: 25,
            ),
          ),
          GestureDetector(onTap: handleTap, child: SizedBox(width: 5)),
          GestureDetector(
            onTap: handleTap,
            child: Obx(() => Text(
                  '${profileController.userCredits.value.toStringAsFixed(0)}',
                  style: TextStyle(
                    color: kSecondaryColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                  overflow: TextOverflow.ellipsis,
                )),
          ),
        ],
      ),
    );
  }
}
