import 'package:task_management_app/controller/project_controller/project_controller.dart'; // Import ProjectController
import 'package:task_management_app/view/screens/company/projects/add_project/add_project.dart';
import 'package:task_management_app/view/screens/company/tasks/completed_tasks.dart';
import 'package:task_management_app/view/screens/company/tasks/running_tasks.dart';
import 'package:task_management_app/view/screens/company/tasks/starting_tasks.dart';
import 'package:task_management_app/constant/app_colors.dart';
import 'package:task_management_app/view/widget/custom_app_bar.dart';
import 'package:task_management_app/view/widget/dashboard_tiles.dart';
import 'package:task_management_app/view/widget/my_text.dart';
import 'package:task_management_app/view/widget/task_widget.dart'; // Import TasKWidget
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EHome extends StatefulWidget {
  const EHome({Key? key}) : super(key: key);

  @override
  State<EHome> createState() => _EHomeState();
}

class _EHomeState extends State<EHome> {
  DateTime now = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProjectController>(
      init: ProjectController(),
      builder: (controller) {
        final int startingTasksCount = controller.projects
            .where((project) => project.statuses == 'starting')
            .length;
        final int runningTasksCount = controller.projects
            .where((project) => project.statuses == 'in_progress')
            .length;
        final int completedTasksCount = controller.projects
            .where((project) => project.statuses == 'completed')
            .length;

        return PopScope(
          canPop: false,
          child: Scaffold(
            appBar: const CustomAppBarWithLogo(),
            body: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: MyText(
                    text: controller.projects.length == 1
                        ? 'My Project'
                        : 'My Projects',
                    size: 18,
                    weight: FontWeight.w500,
                  ),
                ),
                SizedBox(
                  height: 25,
                ),
                Padding(
                  padding: EdgeInsets.only(right: 10, left: 10),
                  child: Row(
                    children: [
                      Expanded(
                        child: dashBoardTiles('Create', 'New', kRedColor,
                            () => Get.to(() => AddProject()), true),
                      ),
                      const SizedBox(
                        width: 15,
                      ),
                      Expanded(
                        child: dashBoardTiles(
                            'Starting',
                            '$startingTasksCount',
                            kBlueColor,
                            () => Get.to(() => const StartingTasks()),
                            startingTasksCount > 1 ? false : true),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 15,
                ),
                Padding(
                  padding: EdgeInsets.only(right: 10, left: 10),
                  child: Row(
                    children: [
                      Expanded(
                        child: dashBoardTiles(
                            'In Progress',
                            '$runningTasksCount',
                            kYellowColor,
                            () => Get.to(() => const RunningTasks()),
                            runningTasksCount > 1 ? false : true),
                      ),
                      const SizedBox(
                        width: 15,
                      ),
                      Expanded(
                        child: dashBoardTiles(
                            'Completed',
                            '$completedTasksCount',
                            kGreenColor,
                            () => Get.to(() => const CompletedTasks()),
                            completedTasksCount != 1 ? false : true),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: MyText(
                    text: controller.projects.length == 1
                        ? 'My Recent Project'
                        : 'My Recent Projects',
                    size: 16,
                    weight: FontWeight.w500,
                    paddingTop: 30,
                  ),
                ),
                const SizedBox(
                  height: 15,
                ),
                Expanded(
                  child: Obx(() {
                    if (controller.isLoading.value) {
                      return Center(child: CircularProgressIndicator());
                    }

                    if (controller.projects.isEmpty) {
                      return Center(child: Text('No projects found'));
                    }

                    return ListView.builder(
                      padding: EdgeInsets.symmetric(
                        horizontal: 15,
                      ),
                      itemCount: controller.projects.length,
                      physics: const BouncingScrollPhysics(),
                      itemBuilder: (context, index) {
                        var project = controller.projects[index];
                        return TasKWidget(
                          project: project,
                        );
                      },
                    );
                  }),
                ),
                const SizedBox(
                  height: 60,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
