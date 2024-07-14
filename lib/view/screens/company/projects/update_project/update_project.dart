import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_management_app/constant/app_colors.dart';
import 'package:task_management_app/constant/app_images.dart';
import 'package:task_management_app/constant/app_styling.dart';
import 'package:task_management_app/controller/chat_controller/chat_head_controller.dart';
import 'package:task_management_app/controller/project_controller/project_controller.dart';
import 'package:task_management_app/view/screens/company/projects/add_project/add_project.dart';
import 'package:task_management_app/view/screens/company/projects/add_user/add_user.dart';
import 'package:task_management_app/view/widget/custom_app_bar.dart';
import 'package:task_management_app/view/widget/my_button.dart';
import 'package:task_management_app/view/widget/my_text.dart';
import 'package:dotted_border/dotted_border.dart';

class UpdateProject extends StatefulWidget {
  final int projectID;

  UpdateProject({Key? key, required this.projectID}) : super(key: key);

  @override
  _UpdateProjectState createState() => _UpdateProjectState();
}

class _UpdateProjectState extends State<UpdateProject> {
  final ProjectController projectController = Get.put(ProjectController());
  final ChatHeadController chatHeadController = Get.put(ChatHeadController());

  @override
  void initState() {
    super.initState();
    projectController.fetchProject(widget.projectID).then((_) {
      // Set the assigned users in chatHeadController
      chatHeadController.selectedUserIds.value = projectController.assignedUsers.map((user) => user.id).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Update Project',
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
                  labelText: 'Project name',
                  hintText: 'Type here...',
                  controller: projectController.projectNameController,
                ),
                AddProjectInputField(
                  labelText: 'Project description (1000)',
                  hintText: 'Type here...',
                  controller: projectController.projectDescriptionController,
                  maxLines: 4,
                ),
                Obx(() {
                  return DropdownButton<String>(
                    isExpanded: true,
                    underline: SizedBox(),
                    value: projectController.selectedStatus.value,
                    items: ['starting', 'in_progress', 'completed']
                        .map((status) => DropdownMenuItem(
                              value: status,
                              child: Text(
                                  projectController.getReadableStatus(status)),
                            ))
                        .toList(),
                    onChanged: (String? value) {
                      if (value != null) {
                        projectController.selectedStatus.value = value;
                        print(value);
                      }
                    },
                  );
                }),
                SizedBox(
                  height: 20,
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
                        onTap: () async {
                          final selectedUsers =
                              await Get.to(() => ConnectedUsersScreen(
                                    assignedUserIds: projectController
                                        .assignedUsers
                                        .map((user) => user.id)
                                        .toList(),
                                  ));

                          if (selectedUsers != null) {
                            setState(() {
                              projectController.assignedUsers.clear(); // Clear current users
                              projectController.assignedUsers.addAll(
                                  selectedUsers.map((id) => User(
                                      id: id,
                                      name: '',
                                      email: ''))); // Update with selected users
                              chatHeadController.selectedUserIds.value = selectedUsers; // Update chatHeadController
                            });
                          }
                        },
                        child: DottedBorder(
                          borderType: BorderType.RRect,
                          radius: const Radius.circular(100),
                          color: kSecondaryColor,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: const ClipRRect(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(100)),
                              child: SizedBox(
                                child: Text("Add Users"),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Obx(() {
                        return Wrap(
                          spacing: 8.0,
                          children: chatHeadController.selectedUserIds.map((userId) {
                            final user = chatHeadController.chatHeads
                                .firstWhere((user) => user.userID == userId);
                            return Chip(
                              avatar: CircleAvatar(
                                backgroundImage: user.profileImage != null
                                    ? NetworkImage(user.profileImage!)
                                    : AssetImage(
                                            'assets/images/default_profile.png')
                                        as ImageProvider,
                              ),
                              label: Text('${user.name} ${user.lastName}'),
                              onDeleted: () {
                                setState(() {
                                  chatHeadController.selectedUserIds.remove(userId);
                                });
                              },
                            );
                          }).toList(),
                        );
                      }),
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
                  if (projectController.projectNameController.text.isEmpty) {
                    Get.snackbar('Error', 'Name is required');
                    return;
                  }
                  if (projectController.projectDescriptionController.text.isEmpty) {
                    Get.snackbar('Error', 'Description is required');
                    return;
                  }
                  await projectController.updateProject(
                    widget.projectID,
                    projectController.projectNameController.text,
                    projectController.projectDescriptionController.text,
                    projectController.selectedStatus.value,
                    chatHeadController.selectedUserIds,
                  );
                },
                text: 'Update Project',
              ),
            ),
          ),
        ),
      ),
    );
  }
}
