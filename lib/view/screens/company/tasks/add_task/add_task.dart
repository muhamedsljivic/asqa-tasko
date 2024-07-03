import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_management_app/constant/app_colors.dart';
import 'package:task_management_app/controller/company_controller/task_controller/task_controller.dart';
import 'package:task_management_app/controller/login_controller/login_controller.dart';
import 'package:task_management_app/controller/project_controller/project_controller.dart';
import 'package:task_management_app/model/task_model/task_model.dart';
import 'package:task_management_app/view/screens/company/projects/add_project/add_project.dart';
import 'package:task_management_app/view/screens/company/projects/add_user/add_user.dart';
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

    // Placeholder for assigned users
    final RxList<UserModel> assignedUsers = <UserModel>[].obs;

    // Initialize selectedUser
    final Rx<UserModel?> selectedUser = Rx<UserModel?>(null);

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
                      assignedUsers.assignAll(project.assignees);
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
                    // Padding(
                    //   padding: const EdgeInsets.only(right: 3),
                    //   child: GestureDetector(
                    //     onTap: () async {
                    //       final result =
                    //           await Get.to(() => ConnectedUsersScreen(
                    //                 fromAddTask: true,
                    //                 assignedUsers: assignedUsers
                    //                     .toList(), // Pass assignedUsers to screen
                    //               ));
                    //       if (result != null && result.isNotEmpty) {
                    //         selectedUser.value = result.first;
                    //       }
                    //     },
                    //     child: DottedBorder(
                    //       borderType: BorderType.RRect,
                    //       radius: const Radius.circular(100),
                    //       color: kSecondaryColor,
                    //       child: const ClipRRect(
                    //         borderRadius: BorderRadius.all(
                    //           Radius.circular(100),
                    //         ),
                    //         child: SizedBox(
                    //           height: 38,
                    //           width: 38,
                    //           child: Icon(
                    //             Icons.add,
                    //             size: 30,
                    //             color: kSecondaryColor,
                    //           ),
                    //         ),
                    //       ),
                    //     ),
                    //   ),
                    // ),
                    Expanded(
                      child: Obx(() => Wrap(
                            spacing: 8.0,
                            children: assignedUsers.map((user) {
                              return ChoiceChip(
                                label: Text(user.name),
                                selected: selectedUser.value?.id == user.id,
                                onSelected: (selected) {
                                  if (selected) {
                                    selectedUser.value = user;
                                  } else {
                                    selectedUser.value = null;
                                  }
                                },
                              );
                            }).toList(),
                          )),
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
                  if (loginController.userCredits.value < 50) {
                    showClaimReward(context);
                  } else {
                    taskController.addTask(
                      taskNameController.text,
                      taskDescriptionController.text,
                      selectedProjectId.value,
                      selectedUser.value!.id, // Pass selected user ID
                    );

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
