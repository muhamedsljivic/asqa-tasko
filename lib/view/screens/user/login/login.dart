import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_management_app/constant/app_images.dart';
import 'package:task_management_app/controller/login_controller/login_controller.dart';
import 'package:task_management_app/constant/app_colors.dart';
import 'package:task_management_app/constant/app_styling.dart';
import 'package:task_management_app/view/screens/launch/get_started.dart';
import 'package:task_management_app/view/screens/user/sign_up/sign_up.dart';
import 'package:task_management_app/view/screens/user/forgot_password/reset.dart';
import 'package:task_management_app/view/widget/my_button.dart';
import 'package:task_management_app/view/widget/my_text.dart';
import 'package:task_management_app/view/widget/my_text_field.dart';

class Login extends StatefulWidget {
  const Login({Key? key}) : super(key: key);

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  int _currentIndex = 0;
  final ValueNotifier<bool> _isPasswordVisible =
      ValueNotifier<bool>(false); // ValueNotifier for password visibility

  void _getCurrentIndex(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  final List<String> _tabs = [
    'Sign in',
    'Register',
  ];

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LoginController>(
      init: LoginController(),
      builder: (controller) {
        return Scaffold(
          resizeToAvoidBottomInset: false,
          appBar: AppBar(
            leading: Padding(
              padding: const EdgeInsets.only(left: 10),
              child: IconButton(
                padding: EdgeInsets.zero,
                onPressed: () => Get.to(() => const GetStarted()),
                icon: Container(
                  height: 40,
                  width: 40,
                  decoration: iconBg,
                  child: Center(
                    child: Image.asset(
                      kArrowBack,
                      width: 24,
                    ),
                  ),
                ),
              ),
            ),
            centerTitle: true,
            title: Image.asset(
              'assets/images/tasko_logo.png',
              height: 70, // Set the height of the logo
            ),
          ),
          body: Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  margin: const EdgeInsets.only(
                    bottom: 15,
                    top: 20,
                    left: 15,
                    right: 15,
                  ),
                  height: 40,
                  padding: const EdgeInsets.all(2.79),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(9.31),
                    color: kTertiaryColor,
                  ),
                  child: Row(
                    children: List.generate(
                      _tabs.length,
                      (index) {
                        return Expanded(
                          child: GestureDetector(
                            onTap: () => _getCurrentIndex(index),
                            child: Container(
                              height: Get.height,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: _currentIndex == index
                                    ? kSecondaryColor
                                    : kTertiaryColor,
                              ),
                              child: Center(
                                child: MyText(
                                  text: _tabs[index],
                                  size: 11.03,
                                  color: _currentIndex == index
                                      ? kPrimaryColor
                                      : kSecondaryColor,
                                  weight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                Expanded(
                  child: _currentIndex == 0 ? _login(controller) : SignUp(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _login(LoginController controller) {
    return Center(
      child: ListView(
        shrinkWrap: true,
        padding: DEFAULT_PADDING,
        physics: const BouncingScrollPhysics(),
        children: [
          MyTextField(
            controller: controller.emailController,
            labelText: 'Email',
            hintText: 'example@gmail.com',
          ),
          ValueListenableBuilder<bool>(
            valueListenable: _isPasswordVisible,
            builder: (context, isPasswordVisible, child) {
              return MyTextField(
                controller: controller.passwordController,
                labelText: 'Password',
                hintText: '**********',
                obSecure:
                    !isPasswordVisible, // Use ValueNotifier value for visibility
                bottomPadding: 0.0,
                suffixIcon: IconButton(
                  icon: Icon(
                    isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                  ),
                  onPressed: () {
                    _isPasswordVisible.value = !isPasswordVisible;
                  },
                ),
              );
            },
          ),
          GestureDetector(
            onTap: () {
              Get.to(() =>
                  const ForgotPasswordScreen()); // Navigation to reset screen
            },
            child: MyText(
              paddingTop: 15.71,
              text: 'Forgot password?',
              size: 13.03,
              color: kSecondaryColor,
              paddingBottom: 38.9,
              align: TextAlign.end,
            ),
          ),
          Obx(() {
            return controller.isLoading.value
                ? const Center(child: CircularProgressIndicator())
                : MyButton(
                    text: 'Sign in',
                    onPressed: () => {controller.login()},
                  );
          }),
          SizedBox(
            height: 50,
          ),
          Image.asset(
            "assets/images/login_photo.png",
            height: 250,
          ),
        ],
      ),
    );
  }
}
