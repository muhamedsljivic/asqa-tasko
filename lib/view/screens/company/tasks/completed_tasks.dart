import 'package:task_management_app/controller/project_controller/project_controller.dart'; // Import ProjectController
import 'package:task_management_app/constant/app_colors.dart';
import 'package:task_management_app/constant/app_styling.dart';
import 'package:task_management_app/view/widget/custom_app_bar.dart';
import 'package:task_management_app/view/widget/my_text.dart';
import 'package:task_management_app/view/widget/task_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CompletedTasks extends StatelessWidget {
  const CompletedTasks({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProjectController>(
      init: ProjectController(),
      builder: (controller) {
        return Scaffold(
          appBar: CustomAppBar(
            title: 'Completed Projects',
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

            var completedTasks = controller.projects
                .where((project) => project.statuses == 'completed')
                .toList();

            return ListView.builder(
              padding: DEFAULT_PADDING,
              shrinkWrap: true,
              itemCount: completedTasks.length,
              physics: const BouncingScrollPhysics(),
              itemBuilder: (context, index) {
                var project = completedTasks[index];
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
