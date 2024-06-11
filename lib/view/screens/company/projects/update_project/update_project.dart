import 'package:task_management_app/constant/app_images.dart';
import 'package:task_management_app/constant/app_colors.dart';
import 'package:task_management_app/constant/app_styling.dart';
import 'package:task_management_app/controller/project_controller/project_controller.dart';
import 'package:task_management_app/view/screens/company/projects/add_project/add_project.dart';
import 'package:task_management_app/view/widget/custom_app_bar.dart';
import 'package:task_management_app/view/widget/my_button.dart';
import 'package:task_management_app/view/widget/my_text.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UpdateProject extends StatefulWidget {
  final int projectID;

  UpdateProject({Key? key, required this.projectID}) : super(key: key);

  @override
  _UpdateProjectState createState() => _UpdateProjectState();
}

class _UpdateProjectState extends State<UpdateProject> {
  final ProjectController projectController = Get.put(ProjectController());

  @override
  void initState() {
    super.initState();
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
                Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      MyText(
                        text: 'Statuses',
                        weight: FontWeight.w500,
                      ),
                    ],
                  ),
                ),
                AddProjectInputField(
                  haveLabel: false,
                  hintText: 'NEW  IN PROGRESS  COMPLETED',
                  // controller: statusesController,
                ),
                AddProjectInputField(
                  labelText: 'Task to add to bucket when in status:',
                  hintText: 'COMPLETED',
                  // controller: bucketStatusController,
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            MyText(
                              text: 'Hide if Public',
                              weight: FontWeight.w500,
                            ),
                            const SizedBox(height: 8),
                            DropdownButtonFormField<String>(
                              // value: isPublicController.text,
                              items: ['No', 'Yes'].map((String value) {
                                return DropdownMenuItem<String>(
                                  value: value,
                                  child: MyText(text: value),
                                );
                              }).toList(),
                              onChanged: (String? newValue) {
                                // isPublicController.text = newValue!;
                              },
                              decoration: InputDecoration(
                                contentPadding:
                                    const EdgeInsets.symmetric(horizontal: 10),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: const BorderSide(
                                    color: kBorderColor,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: const BorderSide(
                                    color: kSecondaryColor,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            MyText(
                              text: 'Request join',
                              weight: FontWeight.w500,
                            ),
                            const SizedBox(height: 8),
                            DropdownButtonFormField<String>(
                              // value: statusesController.text,
                              items: ['No', 'Yes'].map((String value) {
                                return DropdownMenuItem<String>(
                                  value: value,
                                  child: MyText(text: value),
                                );
                              }).toList(),
                              onChanged: (String? newValue) {
                                // statusesController.text = newValue!;
                              },
                              decoration: InputDecoration(
                                contentPadding:
                                    const EdgeInsets.symmetric(horizontal: 10),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: const BorderSide(
                                    color: kBorderColor,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: const BorderSide(
                                    color: kSecondaryColor,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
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
                      child: SizedBox(
                        height: 55,
                        child: ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 7),
                          itemCount:
                              3, // Change this to your user assignments count
                          shrinkWrap: true,
                          physics: const BouncingScrollPhysics(),
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (context, index) {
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
                  // String projectName = projectNameController.text.trim();
                  // String projectDescription =
                  // projectDescriptionController.text.trim();

                  if (projectController.projectNameController.text.isEmpty) {
                    Get.snackbar('Error', 'Name is required');
                    return;
                  }
                  await projectController.updateProject(
                      widget.projectID,
                      projectController.projectNameController.text,
                      projectController.projectDescriptionController.text);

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
