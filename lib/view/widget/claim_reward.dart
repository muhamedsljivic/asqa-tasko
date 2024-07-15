import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:task_management_app/constant/app_images.dart';
import 'package:task_management_app/controller/login_controller/login_controller.dart';
import 'package:task_management_app/controller/profile_controller/profile_controller.dart';
import 'package:task_management_app/view/screens/advertisement/ad_mob_service.dart';

class RewardDialogController extends GetxController {
  RewardedAd? rewardedAd;
  bool isLoading = false;
  bool isRewarded = false;

  void createRewardedAd() {
    isLoading = true;
    update();
    RewardedAd.load(
      adUnitId: AdMobService.rewardedAdUnitId!,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          rewardedAd = ad;
          isLoading = false;
          update();
        },
        onAdFailedToLoad: (LoadAdError error) {
          rewardedAd = null;
          isLoading = false;
          update();
          Get.snackbar('Error', 'Failed to load ad: ${error.message}');
        },
      ),
    );
  }

  void showRewardedAd() {
    if (rewardedAd != null) {
      rewardedAd!.fullScreenContentCallback = FullScreenContentCallback(
        onAdShowedFullScreenContent: (ad) {},
        onAdDismissedFullScreenContent: (ad) {
          ad.dispose();
          createRewardedAd();
        },
        onAdFailedToShowFullScreenContent: (ad, error) {
          ad.dispose();
          createRewardedAd();
        },
      );

      rewardedAd!.setImmersiveMode(true);
      rewardedAd!.show(
        onUserEarnedReward: (AdWithoutView ad, RewardItem reward) async {
          final profileController = Get.find<ProfileController>();
          profileController.userCredits.value += 50; // Update credits live
          print("User credits ${profileController.userCredits.value}");
          try {
            await profileController.addCredits(50); // Persist on server
          } catch (e) {
            Get.snackbar('Error', 'Failed to add credits: $e');
          }
        },
      );
      rewardedAd = null;
    } else {
      Get.snackbar('Error', 'Ad is not loaded yet');
    }
  }
}

void showClaimReward(BuildContext context) {
  final rewardController = Get.put(RewardDialogController());

  rewardController.createRewardedAd();

  Get.dialog(
    GetBuilder<RewardDialogController>(
      builder: (controller) => Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.0),
        ),
        child: Container(
          height: 300,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                rewardImg,
                height: 50,
              ),
              SizedBox(height: 20),
              Text(
                'Low credit balance?',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10),
              Text(
                'If you want to earn an additional 50 coins, click the button below.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                ),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: controller.isLoading
                    ? null
                    : () {
                        Get.back();
                        rewardController.showRewardedAd();
                      },
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (controller.isLoading)
                      Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Colors.white,
                            ),
                          ),
                        ),
                      ),
                    Text('Claim Reward'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
