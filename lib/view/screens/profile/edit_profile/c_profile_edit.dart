import 'package:task_management_app/constant/app_images.dart';
import 'package:task_management_app/constant/app_styling.dart';
import 'package:task_management_app/view/widget/custom_app_bar.dart';
import 'package:task_management_app/view/widget/my_button.dart';
import 'package:task_management_app/view/widget/my_text.dart';
import 'package:task_management_app/view/widget/my_text_field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CProfileEdit extends StatelessWidget {
  const CProfileEdit({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Edit Profile',
      ),
      body: ListView(
        padding: DEFAULT_PADDING,
        physics: const BouncingScrollPhysics(),
        shrinkWrap: true,
        children: [
          const SizedBox(
            height: 20,
          ),
          Center(
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: RadiusHandler.radius100,
                  child: Image.asset(
                    'assets/images/dummy_chat/user.png',
                    height: 100,
                    width: 100,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  bottom: 0,
                  right: 10,
                  child: Image.asset(
                    kAddButtonIcon,
                    height: 18,
                  ),
                ),
              ],
            ),
          ),
          MyText(
            text: 'Change profile picture',
            align: TextAlign.center,
            paddingTop: 15.0,
            paddingBottom: 40.0,
          ),
          CustomTextField(
            labelText: 'Your name',
            hintText: 'example : Gustavo Dias',
          ),
          CustomTextField(
            labelText: 'Your tagline',
            hintText: 'example : UI UX Designer',
          ),
          CustomTextField(
            labelText: 'Your email address',
            hintText: 'email123@gmail.com',
          ),
          CustomTextField(
            labelText: 'Your phone number',
            hintText: '+9105466466646',
          ),
          CustomTextField(
            labelText: 'Your password',
            hintText: '**********',
            obSecure: true,
            haveSuffixIcon: true,
          ),
        ],
      ),
      bottomNavigationBar: BottomAppBar(
        elevation: 0,
        child: SizedBox(
          height: 70,
          child: Center(
            child: SizedBox(
              width: Get.width * 0.8,
              child: MyButton(
                haveCustomElevation: true,
                onPressed: () {},
                text: 'Save profile',
                textSize: 14,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
