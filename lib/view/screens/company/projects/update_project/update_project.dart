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
    projectController.fetchProject(widget.projectID);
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
                            projectController.assignedUsers
                                .clear(); // Clear current users
                            projectController.assignedUsers.addAll(
                                selectedUsers.map((id) => User(
                                    id: id,
                                    name: '',
                                    email: ''))); // Update with selected users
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
                                // height: 38,
                                // width: 38,
                                // child: Icon(
                                //   Icons.add,
                                //   size: 30,
                                //   color: kSecondaryColor,
                                // ),
                                child: Text("Add Users"),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Obx(() {
                        return SizedBox(
                          height: 55,
                          child: ListView.builder(
                            padding: const EdgeInsets.symmetric(horizontal: 7),
                            itemCount: projectController.assignedUsers.length,
                            shrinkWrap: true,
                            physics: const BouncingScrollPhysics(),
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (context, index) {
                              final user =
                                  projectController.assignedUsers[index];
                              return Container(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 10),
                                margin: const EdgeInsets.symmetric(
                                    horizontal: 7, vertical: 7),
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
                                        text: '${user.name} ${user.lastName}',
                                        size: 12,
                                        maxLines: 1,
                                        overFlow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        // Remove user from the assignment list
                                        projectController.assignedUsers
                                            .removeAt(index);
                                      },
                                      child: Image.asset(
                                        kCloseIcon,
                                        color: kPurpleColor,
                                        height: 16,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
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
                  if (projectController
                      .projectDescriptionController.text.isEmpty) {
                    Get.snackbar('Error', 'Description is required');
                    return;
                  }
                  await projectController.updateProject(
                      widget.projectID,
                      projectController.projectNameController.text,
                      projectController.projectDescriptionController.text,
                      projectController.selectedStatus.value,
                      chatHeadController.selectedUserIds);

                  Get.snackbar('Success', 'Project updated successfully');

                  // Navigate back or to another screen if needed
                  Get.back();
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
