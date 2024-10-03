import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_management_app/constant/app_colors.dart';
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
  List<int> assignedUserIds = [];
  int? projectOwnerId;

  @override
  void initState() {
    super.initState();
    fetchProjectData();
  }

  // Metoda za dohvatanje podataka o projektu
  Future<void> fetchProjectData() async {
    await projectController.fetchProject(widget.projectID);
    setState(() {
      // Postavi ID-jeve korisnika
      assignedUserIds = projectController.assignedUsers.map((user) => user.id).toList();

      // Postavi ID vlasnika projekta
      projectOwnerId = projectController.projectOwnerId;
      if (projectOwnerId != null && !assignedUserIds.contains(projectOwnerId)) {
        assignedUserIds.add(projectOwnerId!);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Edit Project',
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
                // Polje za unos naziva projekta
                AddProjectInputField(
                  labelText: 'Project name',
                  hintText: 'Type here...',
                  controller: projectController.projectNameController,
                ),
                
                // Polje za unos opisa projekta
                AddProjectInputField(
                  labelText: 'Project description (1000)',
                  hintText: 'Type here...',
                  controller: projectController.projectDescriptionController,
                  maxLines: 4,
                ),
                SizedBox(height: 20),

                // Naslov za dodavanje korisnika
                MyText(
                  text: 'User assignments',
                  weight: FontWeight.w500,
                  paddingBottom: 8.0,
                ),
                
                // Red sa dugmetom za dodavanje korisnika i prikazom postojećih korisnika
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
                              // Ispravno konvertovanje `result` u `List<int>`
                              assignedUserIds = [
                                ...assignedUserIds,
                                ...result.map((e) => e as int).toSet().toList()
                              ];

                              // Provjeri da li vlasnik projekta ostaje u listi
                              if (projectOwnerId != null &&
                                  !assignedUserIds.contains(projectOwnerId)) {
                                assignedUserIds.add(projectOwnerId!);
                              }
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
                              borderRadius: BorderRadius.all(Radius.circular(100)),
                              child: SizedBox(
                                child: Text("Add Users"),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),

                    // Prikaz liste korisnika u obliku Chip-ova
                    Expanded(
                      child: Wrap(
                        spacing: 8.0,
                        children: assignedUserIds.map((userId) {
                          final user = chatHeadController.chatHeads.firstWhere((user) => user.userID == userId);
                          bool isProjectOwner = userId == projectOwnerId;

                          return Chip(
                            avatar: CircleAvatar(
                              backgroundImage: user.profileImage != null
                                  ? NetworkImage('https://app.asqa-tasko.com/${user.profileImage!}')
                                  : AssetImage('assets/images/default_profile.png') as ImageProvider,
                            ),
                            label: Text('${user.name} ${user.lastName}${isProjectOwner ? " (Owner)" : ""}'),
                            onDeleted: isProjectOwner
                                ? null
                                : () {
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

      // Navigacioni bar sa Save dugmetom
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

                  // Provjeri da li vlasnik projekta ostaje u listi
                  if (projectOwnerId != null && !assignedUserIds.contains(projectOwnerId)) {
                    assignedUserIds.add(projectOwnerId!);
                  }

                  // Ažuriranje projekta
                  await projectController.updateProject(
                    widget.projectID,
                    projectController.projectNameController.text,
                    projectController.projectDescriptionController.text,
                    projectController.selectedStatus.value,
                    assignedUserIds,
                  );
                },
                text: 'Save',
              ),
            ),
          ),
        ),
      ),
    );
  }
}
