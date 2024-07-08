import 'package:flutter/material.dart';
import 'package:get/get.dart';
// import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:task_management_app/controller/login_controller/login_controller.dart';
import 'package:task_management_app/constant/app_colors.dart';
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
      leading: backButton(),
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
  final LoginController loginController = Get.find<LoginController>();
  // RewardedAd? _rewardedAd;

  @override
  void initState() {
    super.initState();
    // _createRewardedAd();
  }

  // void _createRewardedAd() {
  //   if (AdMobService.rewardedAdUnitId != null) {
  //     RewardedAd.load(
  //       adUnitId: AdMobService.rewardedAdUnitId!,
  //       request: const AdRequest(),
  //       rewardedAdLoadCallback: RewardedAdLoadCallback(
  //         onAdLoaded: (ad) {
  //           setState(() {
  //             _rewardedAd = ad;
  //           });
  //         },
  //         onAdFailedToLoad: (LoadAdError error) {
  //           setState(() {
  //             _rewardedAd = null;
  //           });
  //         },
  //       ),
  //     );
  //   } else {
  //     // Handle the case when rewardedAdUnitId is null
  //     setState(() {
  //       _rewardedAd = null;
  //     });
  //     print("rewardedAdUnitId is null");
  //   }
  // }

  // void _showRewardedAd() {
  //   if (_rewardedAd != null) {
  //     _rewardedAd!.fullScreenContentCallback = FullScreenContentCallback(
  //       onAdShowedFullScreenContent: (ad) {},
  //       onAdDismissedFullScreenContent: (ad) {
  //         ad.dispose();
  //         _createRewardedAd();
  //       },
  //       onAdFailedToShowFullScreenContent: (ad, error) {
  //         ad.dispose();
  //         _createRewardedAd();
  //       },
  //     );

  //     _rewardedAd!.setImmersiveMode(true);
  //     _rewardedAd!.show(
  //       onUserEarnedReward: (AdWithoutView ad, RewardItem reward) {
  //         loginController.userCredits.value += 30;
  //       },
  //     );
  //     _rewardedAd = null;
  //   }
  // }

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
                  '${loginController.userCredits.value.toStringAsFixed(0)}',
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
