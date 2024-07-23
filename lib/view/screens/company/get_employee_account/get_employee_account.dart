import 'package:task_management_app/constant/app_colors.dart';
import 'package:task_management_app/constant/app_styling.dart';
import 'package:task_management_app/view/widget/back_button.dart';
import 'package:task_management_app/view/widget/my_button.dart';
import 'package:task_management_app/view/widget/my_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sliver_tools/sliver_tools.dart';

class GetEmployeeAccount extends StatelessWidget {
  const GetEmployeeAccount({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NestedScrollView(
        physics: const BouncingScrollPhysics(),
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
          return [
            SliverAppBar(
              toolbarHeight: 60,
              centerTitle: true,
              pinned: true,
              leading: backButton(context),
              title: MyText(
                text: 'Employee account',
                weight: FontWeight.w500,
                color: kBlackColor2,
                size: 14,
              ),
              expandedHeight: 210,
              flexibleSpace: ListView(
                padding: const EdgeInsets.only(top: 120),
                physics: const BouncingScrollPhysics(),
                children: [
                  ListTile(
                    title: MyText(
                      text: 'Total Employee',
                      weight: FontWeight.w500,
                    ),
                    trailing: Container(
                      width: 112,
                      height: 30,
                      decoration: BoxDecoration(
                        borderRadius: RadiusHandler.radius10,
                        color: kSecondaryColor.withOpacity(0.1),
                      ),
                      padding: const EdgeInsets.all(5),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                            onTap: () {},
                            child: Image.asset(
                              'assets/images/decreament.png',
                              height: 24,
                            ),
                          ),
                          MyText(
                            text: '02',
                          ),
                          GestureDetector(
                            onTap: () {},
                            child: Image.asset(
                              'assets/images/increament.png',
                              height: 24,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Center(
                    child: SizedBox(
                      width: Get.width * 0.8,
                      child: MyButton(
                        onPressed: () {},
                        text: 'Generate employee',
                        haveCustomElevation: true,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            MultiSliver(
              children: [
                SliverPinnedHeader(
                  child: Container(
                    height: 50,
                    color: kPrimaryColor,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: MyText(
                        text: 'Previous employee',
                        weight: FontWeight.w500,
                        paddingLeft: 15,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ];
        },
        body: ListView.builder(
          physics: const BouncingScrollPhysics(),
          padding: DEFAULT_PADDING,
          itemCount: 10,
          itemBuilder: (context, index) {
            return PreviousEmployeesTiles(
              email: 'email123@gmail.com',
              password: '1234567',
            );
          },
        ),
      ),
    );
  }
}

// ignore: must_be_immutable
class PreviousEmployeesTiles extends StatelessWidget {
  PreviousEmployeesTiles({
    Key? key,
    this.email,
    this.password,
  }) : super(key: key);

  String? email, password;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: kPrimaryColor,
        borderRadius: RadiusHandler.radius10,
        boxShadow: [
          BoxShadow(
            color: kBlackColor.withOpacity(0.04),
            offset: const Offset(2, 2),
            blurRadius: 6,
          ),
        ],
      ),
      child: ListTile(
        title: MyText(
          text: 'Email : $email',
          size: 12,
        ),
        subtitle: MyText(
          text: 'Password : $password',
          size: 12,
        ),
        trailing: GestureDetector(
          onTap: () {},
          child: Container(
            width: 70,
            height: 30,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(50),
              color: kSecondaryColor.withOpacity(0.1),
            ),
            child: Center(
              child: MyText(
                text: 'copy',
                color: kSecondaryColor,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
