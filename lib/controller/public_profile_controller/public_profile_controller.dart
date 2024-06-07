import 'package:task_management_app/model/public_profile_model/public_profile_model.dart';
import 'package:get/get.dart';

class PublicProfileController extends GetxController {
  final List<PublicProfileModel> dummyProfiles = [
    PublicProfileModel(
      profileImage: 'assets/images/dummy_public_accounts/d1.png',
      name: 'Livia Lipshutz',
      status: 'UI UX Designer',
    ),
    PublicProfileModel(
      profileImage: 'assets/images/dummy_public_accounts/d2.png',
      name: 'Maren Lubin',
      status: 'UI UX Designer',
    ),
    PublicProfileModel(
      profileImage: 'assets/images/dummy_public_accounts/d3.png',
      name: 'Maria Ekstrom Bothman',
      status: 'UI UX Designer',
    ),
    PublicProfileModel(
      profileImage: 'assets/images/dummy_public_accounts/d4.png',
      name: 'Carla Carder',
      status: 'UI UX Designer',
    ),
    PublicProfileModel(
      profileImage: 'assets/images/dummy_public_accounts/d5.png',
      name: 'Paityn Levin',
      status: 'UI UX Designer',
    ),
    PublicProfileModel(
      profileImage: 'assets/images/dummy_public_accounts/d6.png',
      name: 'Aspen Baptista',
      status: 'UI UX Designer',
    ),
    PublicProfileModel(
      profileImage: 'assets/images/dummy_public_accounts/d7.png',
      name: 'Lindsey Lubin',
      status: 'UI UX Designer',
    ),
  ];

  List<PublicProfileModel> get getDummyProfiles => dummyProfiles;
}
