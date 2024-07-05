import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_management_app/controller/company_controller/task_controller/task_controller.dart';
import 'package:task_management_app/controller/login_controller/login_controller.dart';
import 'package:task_management_app/controller/project_controller/project_controller.dart';
import 'package:task_management_app/model/task_model/task_model.dart';
import 'package:task_management_app/view/screens/bottom_nav_bar/bottom_nav_bar.dart';
import 'package:task_management_app/view/screens/company/projects/add_project/add_project.dart';
import 'package:task_management_app/view/widget/claim_reward.dart';
import 'package:task_management_app/view/widget/custom_app_bar.dart';
import 'package:task_management_app/view/widget/custom_project_dropdown.dart';
import 'package:task_management_app/view/widget/my_button.dart';
import 'package:task_management_app/view/widget/my_text.dart';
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

    final RxList<UserModel> assignedUsers = <UserModel>[].obs;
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
                  selectedItem: selectedProjectId.value == 0
                      ? null
                      : projectController.projects.firstWhere(
                          (project) => project.id == selectedProjectId.value,
                          orElse: () => ProjectModel(
                              id: 0, projectName: '', projectDesc: ''),
                        ),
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
<<<<<<< HEAD
                // Obx(() => DropdownButton<UserModel>(
                //       isExpanded: true,
                //       hint: Text("Select User"),
                //       value: selectedUser.value,
                //       onChanged: (UserModel? newUser) {
                //         selectedUser.value = newUser;
                //       },
                //       items: assignedUsers.map((UserModel user) {
                //         return DropdownMenuItem<UserModel>(
                //           value: user,
                //           child: Text(user.name),
                //         );
                //       }).toList(),
                //     )),
=======
                Row(
                  children: [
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
>>>>>>> 87eaf6fec1009da9e58394700711425f7fc66a36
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
<<<<<<< HEAD
              child: Obx(() {
                return taskController.isLoading.value
                    ? const Center(child: CircularProgressIndicator())
                    : MyButton(
                        haveRoundedEdges: true,
                        haveCustomElevation: true,
                        onPressed: () async {
                          if (selectedProjectName.isEmpty) {
                            Get.snackbar(
                                'Error', 'Selecting project is required');
                            return;
                          } else if (taskNameController.text.isEmpty) {
                            Get.snackbar('Error', 'Task name is required');
                            return;
                          } else if (taskDescriptionController.text.isEmpty) {
                            Get.snackbar(
                                'Error', 'Task description is required');
                            return;
                          } else if (selectedUser.value == null) {
                            Get.snackbar('Error', 'Selecting user is required');
                            return;
                          }
                          if (loginController.userCredits.value < 50) {
                            showClaimReward(context);
                          } else {
                            await taskController.addTask(
                              taskNameController.text,
                              taskDescriptionController.text,
                              selectedProjectId.value,
                              selectedUser.value!.id,
                            );

                            if (!taskController.isLoading.value) {
                              Get.snackbar('Success', 'Task is created');
                              Get.to(() => BottomNavBar());
                            }
                          }
                        },
                        text: 'Create Task',
                      );
              }),
=======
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
                    bool success = await taskController.addTask(
                      taskNameController.text,
                      taskDescriptionController.text,
                      selectedProjectId.value,
                      selectedUser.value?.id ?? 0, // Pass selected user ID or 0 if null
                    );

                    if (success) {
                      Get.back(); // Return to the previous screen
                    }
                  }
                },
                text: 'Create Task',
              ),
>>>>>>> 87eaf6fec1009da9e58394700711425f7fc66a36
            ),
          ),
        ),
      ),
    );
  }
}
