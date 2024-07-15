import 'package:task_management_app/controller/project_controller/project_controller.dart'; // Import ProjectController
import 'package:task_management_app/constant/app_colors.dart';
import 'package:task_management_app/constant/app_styling.dart';
import 'package:task_management_app/view/widget/custom_app_bar.dart';
import 'package:task_management_app/view/widget/my_text.dart';
import 'package:task_management_app/view/widget/task_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RunningTasks extends StatelessWidget {
  const RunningTasks({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProjectController>(
      init: ProjectController(),
      builder: (controller) {
        return Scaffold(
          appBar: CustomAppBar(
            title: 'In Progress Projects',
          ),
          body: Obx(() {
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

            var runningTasks = controller.projects
                .where((project) => project.statuses == 'in_progress')
                .toList();

            return ListView.builder(
              padding: DEFAULT_PADDING,
              shrinkWrap: true,
              itemCount: runningTasks.length,
              physics: const BouncingScrollPhysics(),
              itemBuilder: (context, index) {
                var project = runningTasks[index];
                return TasKWidget(
                  project: project,
                );
              },
            );
          }),
        );
      },
    );
  }
}
