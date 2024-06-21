import 'dart:io';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:task_management_app/controller/login_controller/login_controller.dart';
import 'package:task_management_app/constant/app_colors.dart';
import 'package:task_management_app/view/screens/advertisement/ad_mob_service.dart';
import 'package:task_management_app/view/widget/my_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'back_button.dart';

class CustomAppBar extends StatefulWidget implements PreferredSizeWidget {
  CustomAppBar({
    Key? key,
    this.title,
  }) : super(key: key);
  String? title;

  @override
  State<CustomAppBar> createState() => _CustomAppBarState();

  @override
  Size get preferredSize => const Size.fromHeight(60);
}

class _CustomAppBarState extends State<CustomAppBar> {
  @override
  Widget build(BuildContext context) {
    return AppBar(
      centerTitle: true,
      leading: backButton(), // fixati ovo
      title: MyText(
        text: '${widget.title}',
        weight: FontWeight.w500,
        color: kBlackColor2,
        size: 14,
      ),
    );
  }

  Size get preferredSize => const Size.fromHeight(60);
}

class CustomAppBarWithLogo extends StatefulWidget
    implements PreferredSizeWidget {
  const CustomAppBarWithLogo({Key? key}) : super(key: key);

  @override
  State<CustomAppBarWithLogo> createState() => _CustomAppBarWithLogoState();

  @override
  Size get preferredSize => const Size.fromHeight(60);
}

class _CustomAppBarWithLogoState extends State<CustomAppBarWithLogo> {
  final LoginController loginController = Get.find<LoginController>();
  RewardedAd? _rewardedAd;

  @override
  void initState() {
    super.initState();
    _createRewardedAd();
  }

  void _createRewardedAd() {
    print("Loading rewarded ad...");
    RewardedAd.load(
      adUnitId: AdMobService.rewardedAdUnitId!,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          print("Rewarded Ad Loaded");
          setState(() {
            _rewardedAd = ad;
          });
        },
        onAdFailedToLoad: (LoadAdError error) {
          print("Failed to load rewarded ad: ${error.message}");
          setState(() {
            _rewardedAd = null;
          });
        },
      ),
    );
  }

  void _showRewardedAd() {
    if (_rewardedAd != null) {
      print("Showing rewarded ad...");
      _rewardedAd!.fullScreenContentCallback = FullScreenContentCallback(
        onAdShowedFullScreenContent: (ad) {
          print("Ad showed full screen content.");
        },
        onAdDismissedFullScreenContent: (ad) {
          print("Ad dismissed full screen content.");
          ad.dispose();
          _createRewardedAd();
        },
        onAdFailedToShowFullScreenContent: (ad, error) {
          print("Ad failed to show full screen content: $error");
          ad.dispose();
          _createRewardedAd();
        },
        onAdImpression: (ad) {
          print("Ad impression.");
        },
        onAdClicked: (ad) {
          print("Ad clicked.");
        },
      );

      _rewardedAd!.setImmersiveMode(true);
      _rewardedAd!.show(
        onUserEarnedReward: (AdWithoutView ad, RewardItem reward) {
          print("User earned reward: ${reward.amount} ${reward.type}");
          loginController.userCredits.value += 30;
        },
      );
      _rewardedAd = null;
    } else {
      print("Rewarded ad is not available.");
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppBar(
      centerTitle: true,
      leading: Icon(Icons.abc),
      title: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            'assets/images/hc_icon.png',
            height: 25,
          ),
          SizedBox(width: 5),
          Obx(() => Text(
                '${loginController.userCredits.value.toStringAsFixed(0)}',
                style: TextStyle(
                  color: kSecondaryColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
                overflow: TextOverflow.ellipsis,
              )),
          ElevatedButton(
            onPressed: _showRewardedAd,
            child: Text("Watch video"),
          ),
        ],
      ),
    );
  }
}
