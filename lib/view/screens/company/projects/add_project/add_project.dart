import 'package:task_management_app/config/routes/routes.dart';
import 'package:task_management_app/constant/app_images.dart';
import 'package:task_management_app/constant/app_colors.dart';
import 'package:task_management_app/constant/app_styling.dart';
import 'package:task_management_app/controller/chat_controller/chat_head_controller.dart';
import 'package:task_management_app/controller/login_controller/login_controller.dart';
import 'package:task_management_app/controller/project_controller/project_controller.dart';
import 'package:task_management_app/view/screens/bottom_nav_bar/bottom_nav_bar.dart';
import 'package:task_management_app/view/screens/company/projects/add_user/add_user.dart';
import 'package:task_management_app/view/widget/claim_reward.dart';

import 'package:task_management_app/view/widget/custom_app_bar.dart';
import 'package:task_management_app/view/widget/my_button.dart';
import 'package:task_management_app/view/widget/my_text.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddProject extends StatefulWidget {
  AddProject({Key? key}) : super(key: key);

  @override
  _AddProjectState createState() => _AddProjectState();
}

class _AddProjectState extends State<AddProject> {
  final ProjectController projectController = Get.put(ProjectController());
  final ChatHeadController chatHeadController = Get.find<ChatHeadController>();
  final LoginController loginController = Get.find<LoginController>();

  final TextEditingController projectNameController = TextEditingController();
  final TextEditingController projectDescriptionController =
      TextEditingController();

  List<int> assignedUserIds = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Create Project',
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
                  controller: projectNameController,
                ),
                AddProjectInputField(
                  labelText: 'Project description (1000)',
                  hintText: 'Type here...',
                  controller: projectDescriptionController,
                  maxLines: 4,
                ),
                MyText(
                  text: 'Users',
                  weight: FontWeight.w500,
                  paddingBottom: 8.0,
                ),
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 3),
                      child: GestureDetector(
                        onTap: () async {
                          var result = await Get.to(() => ConnectedUsersScreen(
                                fromAddTask: false,
                                assignedUserIds: assignedUserIds,
                              ));

                          if (result != null) {
                            setState(() {
                              assignedUserIds = result;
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
                      child: Wrap(
                        spacing: 8.0,
                        children: assignedUserIds.map((userId) {
                          final user = chatHeadController.chatHeads
                              .firstWhere((user) => user.userID == userId);
                          return Chip(
                            avatar: CircleAvatar(
                              backgroundImage: user.profileImage != null
                                  ? NetworkImage(user.profileImage!)
                                  : AssetImage('assets/images/default_profile.png') as ImageProvider,
                            ),
                            label: Text('${user.name} ${user.lastName}'),
                            onDeleted: () {
                              setState(() {
                                assignedUserIds.remove(userId);
                              });
                            },
                          );
                        }).toList(),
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
                  String projectName = projectNameController.text.trim();
                  String projectDescription =
                      projectDescriptionController.text.trim();

                  if (projectName.isEmpty) {
                    Get.snackbar('Error', 'Name is required');
                    return;
                  }

                  if (loginController.userCredits.value < 1000) {
                    showClaimReward(context);
                  } else {
                    bool success = await projectController.addProject(
                      projectName,
                      projectDescription,
                      assignedUserIds,
                    );
<<<<<<< HEAD

                    if (success) {
                      Get.snackbar('Success', 'Project is created');
                      Get.offAllNamed(AppLinks.bottomNavBar);
                    } else {
                      Get.snackbar('Error', 'Failed to create project');
                    }
=======
                    Get.snackbar('Success', 'Project is created');
                    Get.to(BottomNavBar());
>>>>>>> ce2729d1f8086347d404c1abccef951c676966c2
                  }
                },
                text: 'Create Project',
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class AddProjectInputField extends StatefulWidget {
  var labelText, hintText;
  bool? haveLabel, haveCalendar;
  int? maxLines;
  TextEditingController? controller = TextEditingController();

  AddProjectInputField({
    Key? key,
    this.labelText,
    this.hintText,
    this.maxLines = 1,
    this.controller,
    this.haveCalendar = false,
    this.haveLabel = true,
  }) : super(key: key);

  @override
  _AddProjectInputFieldState createState() => _AddProjectInputFieldState();
}

class _AddProjectInputFieldState extends State<AddProjectInputField> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 25,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          widget.haveLabel == true
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      '${widget.labelText}',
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
          TextFormField(
            maxLines: widget.maxLines!,
            controller: widget.controller,
            style: const TextStyle(
              fontSize: 12,
              color: kBlackColor2,
            ),
            textAlignVertical: TextAlignVertical.center,
            decoration: InputDecoration(
              prefixIconConstraints: BoxConstraints(
                minWidth: widget.haveCalendar == true ? 50.0 : 0.0,
              ),
              prefixIcon: widget.haveCalendar == true
                  ? GestureDetector(
                      onTap: () => Get.dialog(
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Card(
                              margin: const EdgeInsets.symmetric(
                                horizontal: 15,
                              ),
                              shape: RadiusHandler.roundedRadius16,
                              child: const Padding(
                                padding: EdgeInsets.all(15),
                              ),
                            ),
                          ],
                        ),
                      ),
                      child: Image.asset(
                        kCalendarIcon,
                        height: 20,
                      ),
                    )
                  : const SizedBox(
                      width: 10,
                      height: 10,
                    ),
              hintText: '${widget.hintText}',
              hintStyle: const TextStyle(
                fontSize: 12,
                color: kBlackColor2,
              ),
              enabledBorder: TextFieldStyling.roundedBorder,
              focusedBorder: TextFieldStyling.roundedBorder,
            ),
          ),
        ],
      ),
    );
  }
}
