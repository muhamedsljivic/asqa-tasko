import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_management_app/constant/app_colors.dart';
import 'package:task_management_app/controller/company_controller/task_controller/task_controller.dart';
import 'package:task_management_app/controller/login_controller/login_controller.dart';
import 'package:task_management_app/controller/project_controller/project_controller.dart';
import 'package:task_management_app/view/widget/claim_reward.dart';
import 'package:task_management_app/view/widget/custom_app_bar.dart';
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
    final RxString selectedStatus = ''.obs;
    final RxList<User> assignedUsers = <User>[].obs;
    final Rx<User?> selectedUser = Rx<User?>(null);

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
                AddProjectInputField(
                  labelText: 'Project',
                  hintText: 'Select Project',
                  child: Obx(() {
                    return DropdownButton<ProjectModel>(
                      hint: Text('Select Project'),
                      value: projectController.projects.firstWhereOrNull(
                          (project) => project.id == selectedProjectId.value),
                      onChanged: (ProjectModel? project) {
                        if (project != null) {
                          print(project.assignees);
                          selectedProjectName.value = project.projectName;
                          selectedProjectId.value = project.id ?? 0;
                          assignedUsers.assignAll(project.assignees);
                        }
                      },
                      items: projectController.projects
                          .map((ProjectModel project) {
                        return DropdownMenuItem<ProjectModel>(
                          value: project,
                          child: Text(project.projectName),
                        );
                      }).toList(),
                      isExpanded: true,
                    );
                  }),
                ),
                AddProjectInputField(
                  labelText: 'Task name',
                  hintText: 'Type here...',
                  controller: taskNameController,
                ),
                AddProjectInputField(
                  labelText: 'Task description (1000)',
                  hintText: 'Type here...',
                  controller: taskDescriptionController,
                  maxLines: 4,
                ),
                MyText(
                  text: 'Task status',
                  weight: FontWeight.w500,
                  paddingBottom: 8.0,
                ),
                Obx(() {
                  return DropdownButton<String>(
                    isExpanded: true,
                    underline: SizedBox(),
                    value: selectedStatus.value.isEmpty
                        ? null
                        : selectedStatus.value,
                    hint: Text('Select status'),
                    items: ['starting', 'in_progress', 'completed']
                        .map((status) => DropdownMenuItem(
                              value: status,
                              child: Text(
                                  taskController.getReadableStatus(status)),
                            ))
                        .toList(),
                    onChanged: (String? value) {
                      if (value != null) {
                        selectedStatus.value = value;
                      }
                    },
                  );
                }),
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
                        onTap: () async {
                          // Handle user selection
                        },
                        child: DottedBorder(
                          borderType: BorderType.RRect,
                          radius: const Radius.circular(100),
                          color: kSecondaryColor,
                          child: const ClipRRect(
                            borderRadius:
                                BorderRadius.all(Radius.circular(100)),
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
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: SizedBox(
            height: 50,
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
                } else if (selectedStatus.value.isEmpty) {
                  Get.snackbar('Error', 'Selecting task status is required');
                  return;
                }
                if (loginController.userCredits.value < 250) {
                  showClaimReward(context);
                } else {
                  taskController.addTask(
                    taskNameController.text,
                    taskDescriptionController.text,
                    selectedProjectId.value,
                    selectedUser.value?.id ?? 0,
                    selectedStatus.value,
                  );

                  Get.snackbar('Success', 'Task is created');
                }
              },
              text: 'Create Task',
            ),
          ),
        ),
      ),
    );
  }
}

class AddProjectInputField extends StatelessWidget {
  final String? labelText, hintText;
  final bool? haveLabel;
  final int? maxLines;
  final TextEditingController? controller;
  final Widget? child;

  const AddProjectInputField({
    Key? key,
    this.labelText,
    this.hintText,
    this.maxLines = 1,
    this.controller,
    this.haveLabel = true,
    this.child,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 25,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          haveLabel == true
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      '$labelText',
                      style: const TextStyle(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                  ],
                )
              : const SizedBox(),
          child ??
              TextFormField(
                maxLines: maxLines!,
                controller: controller,
                style: const TextStyle(
                  fontSize: 12,
                  color: kBlackColor2,
                ),
                textAlignVertical: TextAlignVertical.center,
                decoration: InputDecoration(
                  hintText: '$hintText',
                  hintStyle: const TextStyle(
                    fontSize: 12,
                    color: kBlackColor2,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
                    borderSide: BorderSide(
                      color: kBlackColor2,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
                    borderSide: BorderSide(
                      color: kBlackColor2,
                    ),
                  ),
                ),
              ),
        ],
      ),
    );
  }
}
