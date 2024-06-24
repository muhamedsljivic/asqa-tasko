import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_management_app/constant/app_images.dart';
import 'package:task_management_app/constant/app_colors.dart';
import 'package:task_management_app/constant/app_styling.dart';
import 'package:task_management_app/controller/company_controller/task_controller/task_controller.dart';
import 'package:task_management_app/controller/login_controller/login_controller.dart';
import 'package:task_management_app/controller/project_controller/project_controller.dart';
import 'package:task_management_app/view/screens/company/projects/add_project/add_project.dart';
import 'package:task_management_app/view/widget/claim_reward.dart';
import 'package:task_management_app/view/widget/custom_app_bar.dart';
import 'package:task_management_app/view/widget/custom_project_dropdown.dart';
import 'package:task_management_app/view/widget/my_button.dart';
import 'package:task_management_app/view/widget/my_text.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:task_management_app/model/project_model/project_model.dart';

class AddTask extends StatelessWidget {
  AddTask({Key? key}) : super(key: key);

  final ProjectController projectController = Get.put(ProjectController());
  final TaskController taskController = Get.put(TaskController());
  @override
  Widget build(BuildContext context) {
    final TextEditingController taskNameController = TextEditingController();
    final TextEditingController taskDescriptionController =
        TextEditingController();
    final RxString selectedProjectName = ''.obs;
    final RxInt selectedProjectId = 0.obs;
    final LoginController loginController = Get.find<LoginController>();

    return Scaffold(
      appBar: CustomAppBar(
        title: 'Create Task',
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 20),
        shrinkWrap: true,
        physics: const BouncingScrollPhysics(),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AddProjectDropdownField(
                  labelText: "Select Project",
                  items: projectController.projects,
                  onChanged: (ProjectModel? project) {
                    if (project != null) {
                      selectedProjectName.value = project.projectName;
                      selectedProjectId.value = project.id ?? 0;
                      print('Selected Project ID: ${selectedProjectId.value}');
                    }
                  },
                ),
                SizedBox(height: 10),
                AddProjectInputField(
                  labelText: 'Task name',
                  hintText: 'Type here...',
                  controller: taskNameController,
                ),
                AddProjectInputField(
                  labelText: 'Task description (1000)',
                  hintText: 'Type here...',
                  maxLines: 4,
                  controller: taskDescriptionController,
                ),
                MyText(
                  text: 'User assignments',
                  weight: FontWeight.w500,
                  paddingBottom: 8.0,
                ),
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 3),
                      child: GestureDetector(
                        onTap: () {},
                        child: DottedBorder(
                          borderType: BorderType.RRect,
                          radius: const Radius.circular(100),
                          color: kSecondaryColor,
                          child: const ClipRRect(
                            borderRadius: BorderRadius.all(
                              Radius.circular(100),
                            ),
                            child: SizedBox(
                              height: 38,
                              width: 38,
                              child: Icon(
                                Icons.add,
                                size: 30,
                                color: kSecondaryColor,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: SizedBox(
                        height: 55,
                        child: ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 7),
                          itemCount: 3,
                          shrinkWrap: true,
                          physics: const BouncingScrollPhysics(),
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (context, index) {
                            return Container(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 10),
                              margin: const EdgeInsets.symmetric(
                                horizontal: 7,
                                vertical: 7,
                              ),
                              width: 120,
                              decoration: BoxDecoration(
                                color: kPrimaryColor,
                                borderRadius: BorderRadius.circular(50),
                                boxShadow: [
                                  BoxShadow(
                                    color: kBlackColor.withOpacity(0.04),
                                    blurRadius: 6,
                                    offset: const Offset(0, 1),
                                  ),
                                ],
                              ),
                              child: Row(
                                children: [
                                  ClipRRect(
                                    borderRadius: RadiusHandler.radius100,
                                    child: Image.asset(
                                      'assets/images/dummy_chat/user.png',
                                      height: 30,
                                      width: 30,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  Expanded(
                                    child: MyText(
                                      align: TextAlign.center,
                                      text: 'User ${index + 1}',
                                      size: 12,
                                      maxLines: 1,
                                      overFlow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  Image.asset(
                                    kCloseIcon,
                                    color: kPurpleColor,
                                    height: 16,
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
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
                haveRoundedEdges: true,
                haveCustomElevation: true,
                onPressed: () async {
                  if (selectedProjectName.isEmpty) {
                    Get.snackbar('Error', 'Selecting project is required');
                    return;
                  } else if (taskNameController.text.isEmpty) {
                    Get.snackbar('Error', 'Task name is required');
                    return;
                  } else if (taskDescriptionController.text.isEmpty) {
                    Get.snackbar('Error', 'Task description is required');
                    return;
                  }
                  if (loginController.userCredits.value < 4000) {
                    showClaimReward(context);
                  } else {
                    taskController.addTask(
                        taskNameController.text,
                        taskDescriptionController.text,
                        selectedProjectId.value);

                    Get.snackbar('Success', 'Task is created');
                  }
                },
                text: 'Create Task',
              ),
            ),
          ),
        ),
      ),
    );
  }
}
