import 'package:task_management_app/controller/project_controller/project_controller.dart';  // Import ProjectController
import 'package:task_management_app/constant/app_colors.dart';
import 'package:task_management_app/view/widget/my_text.dart';
import 'package:task_management_app/view/widget/task_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class All extends StatelessWidget {
  const All({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProjectController>(
      init: ProjectController(),
      builder: (controller) {
        return Obx(() {
          if (controller.isLoading.value) {
            return Center(child: CircularProgressIndicator());
          }

          if (controller.projects.isEmpty) {
            return Center(
              child: MyText(
                text: 'No task available',
                size: 18,
                weight: FontWeight.w500,
                color: kLightPurpleColor,
              ),
            );
          }

          return ListView(
            padding: const EdgeInsets.only(
              left: 15,
              right: 15,
              top: 20,
              bottom: 70,
            ),
            shrinkWrap: true,
            physics: const BouncingScrollPhysics(),
            children: controller.projects
                .map(
                  (project) => TasKWidget(
                    project: project,
                  ),
                )
                .toList(),
          );
        });
      },
    );
  }
}
