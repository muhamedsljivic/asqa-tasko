import 'dart:io';

class AdMobService {
  static String? get rewardedAdUnitId {
    if (Platform.isAndroid) {
      return 'ca-app-pub-6721490478992832/7567292659';
    } else if (Platform.isIOS) {
      return 'ca-app-pub-6721490478992832/7567292659';
    }
    return null;
  }
}
