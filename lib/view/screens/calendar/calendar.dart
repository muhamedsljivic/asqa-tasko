import 'package:task_management_app/controller/project_controller/project_controller.dart';  // Import ProjectController
import 'package:task_management_app/constant/app_styling.dart';
import 'package:task_management_app/view/widget/calendar.dart';
import 'package:task_management_app/view/widget/custom_app_bar.dart';
import 'package:task_management_app/view/widget/my_text.dart';
import 'package:task_management_app/view/widget/task_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Calendar extends StatelessWidget {
  const Calendar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProjectController>(
      init: ProjectController(),
      builder: (controller) {
        return Scaffold(
          appBar: CustomAppBar(
            title: 'Calendar',
          ),
          body: ListView(
            physics: const BouncingScrollPhysics(),
            padding: DEFAULT_PADDING,
            shrinkWrap: true,
            children: [
              const CalendarWidget(),
              MyText(
                text: 'Your tasks',
                size: 18,
                weight: FontWeight.w500,
              ),
              const SizedBox(
                height: 30,
              ),
              Obx(() {
                if (controller.isLoading.value) {
                  return Center(child: CircularProgressIndicator());
                }

                if (controller.projects.isEmpty) {
                  return Center(child: Text('No projects found'));
                }

                return ListView.builder(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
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
            ],
          ),
        );
      },
    );
  }
}
