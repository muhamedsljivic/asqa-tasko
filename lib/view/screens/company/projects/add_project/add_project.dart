import 'package:task_management_app/config/routes/routes.dart';
import 'package:task_management_app/constant/app_images.dart';
import 'package:task_management_app/constant/app_colors.dart';
import 'package:task_management_app/constant/app_styling.dart';
import 'package:task_management_app/controller/project_controller/project_controller.dart';
import 'package:task_management_app/view/screens/employee/e_home/e_home.dart';
import 'package:task_management_app/view/widget/custom_app_bar.dart';
import 'package:task_management_app/view/widget/my_button.dart';
import 'package:task_management_app/view/widget/my_text.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddProject extends StatelessWidget {
  AddProject({Key? key}) : super(key: key);

  final ProjectController projectController = Get.put(ProjectController());

  final TextEditingController projectNameController = TextEditingController();
  final TextEditingController projectDescriptionController =
      TextEditingController();
  final TextEditingController statusesController = TextEditingController();
  final TextEditingController isPublicController = TextEditingController();
  final TextEditingController bucketStatusController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Create Project',
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(
          vertical: 20,
        ),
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
                ),
                AddProjectInputField(
                  labelText: 'Task to add to bucket when in status:',
                  hintText: 'COMPLETED',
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
                              items: ['No', 'Yes'].map((String value) {
                                return DropdownMenuItem<String>(
                                  value: value,
                                  child: MyText(text: value),
                                );
                              }).toList(),
                              onChanged: (_) {},
                              decoration: InputDecoration(
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                ),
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
                              items: ['No', 'Yes'].map((String value) {
                                return DropdownMenuItem<String>(
                                  value: value,
                                  child: MyText(text: value),
                                );
                              }).toList(),
                              onChanged: (_) {},
                              decoration: InputDecoration(
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                ),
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
                      padding: const EdgeInsets.only(
                        right: 3,
                      ),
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
                          padding: const EdgeInsets.symmetric(
                            horizontal: 7,
                          ),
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
                  String projectName = projectNameController.text.trim();
                  String projectDescription =
                      projectDescriptionController.text.trim();
                  // String status = statusesController.text.trim();
                  // bool isPublic = isPublicController.text.trim() == true;
                  // String bucketStatus = bucketStatusController.text.trim();
                  if (projectName.isEmpty) {
                    Get.snackbar('Error', 'Name is required');
                    return;
                  }
                  Get.snackbar('Success', 'Project is created');

                  await projectController.addProject(
                      projectName, projectDescription);

                  // Get.back();
                  // Navigator.pushReplacementNamed(context, AppLinks.eHome);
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

// ignore: must_be_immutable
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
