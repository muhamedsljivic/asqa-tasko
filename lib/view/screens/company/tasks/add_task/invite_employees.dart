import 'package:task_management_app/controller/company_controller/task_controller/task_controller.dart';
import 'package:task_management_app/constant/app_colors.dart';
import 'package:task_management_app/constant/app_images.dart';
import 'package:task_management_app/constant/app_styling.dart';
import 'package:task_management_app/view/widget/back_button.dart';
import 'package:task_management_app/view/widget/my_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class InviteEmployee extends StatelessWidget {
  const InviteEmployee({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<TaskController>(
      init: TaskController(),
      builder: (controller) {
        return Scaffold(
          appBar: AppBar(
            leading: backButton(context),
            title: searchBar(),
          ),
          body: ListView.builder(
            shrinkWrap: true,
            padding: DEFAULT_PADDING,
            itemCount: controller.getAllEmployees.length,
            physics: const BouncingScrollPhysics(),
            itemBuilder: (context, index) {
              var data = controller.getAllEmployees[index];
              return publicProfileTiles(
                data.profileImage,
                data.name,
                data.status,
                data.isSelected,
                index,
              );
            },
          ),
        );
      },
    );
  }

  Widget publicProfileTiles(
    String? profileImage,
    String name,
    String status,
    bool isSelected,
    int index,
  ) {
    return GetBuilder<TaskController>(
      init: TaskController(),
      builder: (controller) {
        return Container(
          margin: const EdgeInsets.only(bottom: 15),
          decoration: BoxDecoration(
            color: kPrimaryColor,
            borderRadius: RadiusHandler.radius10,
            boxShadow: [
              BoxShadow(
                offset: const Offset(2, 2),
                blurRadius: 8,
                color: kBlackColor.withOpacity(0.04),
              ),
            ],
          ),
          child: ListTile(
            onTap: () => controller.selectEmployees(
              profileImage,
              name,
              status,
              isSelected,
              index,
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 10),
            leading: ClipRRect(
              borderRadius: RadiusHandler.radius10,
              child: Image.asset(
                profileImage!,
                fit: BoxFit.cover,
                height: 50,
                width: 50,
              ),
            ),
            title: MyText(
              text: name,
              weight: FontWeight.w500,
            ),
            subtitle: MyText(
              text: status,
              size: 12,
            ),
            trailing: isSelected
                ? Image.asset(
                    kSelectIcon,
                    height: 16,
                  )
                : const SizedBox(),
          ),
        );
      },
    );
  }

  TextFormField searchBar() {
    return TextFormField(
      style: TextFieldStyling.textStyle,
      textAlignVertical: TextAlignVertical.center,
      decoration: InputDecoration(
        prefixIconConstraints: const BoxConstraints(
          minWidth: 30,
        ),
        prefixIcon: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              kSearchIcon,
              height: 18,
              color: kPurpleColor,
            ),
          ],
        ),
        hintText: 'Search connections',
        hintStyle: TextFieldStyling.hintStyle,
        enabledBorder: TextFieldStyling.enableBorder,
        focusedBorder: TextFieldStyling.focusBorder,
      ),
    );
  }
}
