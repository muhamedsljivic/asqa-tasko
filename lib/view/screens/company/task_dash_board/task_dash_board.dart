import 'package:shared_preferences/shared_preferences.dart';
import 'package:task_management_app/controller/project_controller/project_controller.dart';
import 'package:task_management_app/view/screens/company/projects/update_project/update_project.dart';
import 'package:task_management_app/view/screens/company/task_dash_board/tabs/tasks.dart';
import 'package:task_management_app/constant/app_colors.dart';
import 'package:task_management_app/constant/app_images.dart';
import 'package:task_management_app/constant/app_styling.dart';
import 'package:task_management_app/view/widget/back_button.dart';
import 'package:task_management_app/view/widget/my_text.dart';
import 'package:expandable_text/expandable_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:percent_indicator/percent_indicator.dart';

// ignore: must_be_immutable
class TaskDashBoard extends StatefulWidget {
  TaskDashBoard({
    Key? key,
    required this.id,
    this.projectTitle,
    this.projectDesc,
    this.urgentProject,
    this.projectProgress,
    this.projectStatus,
    this.indicatorProgress,
    this.haveRequestToJoin = false,
    this.assignees,
    this.ownerID,
  }) : super(key: key);

  final int? id;
  final int? ownerID;
  final String? projectTitle;
  final String? projectDesc;
  final bool? urgentProject;
  final int? projectProgress;
  final double? indicatorProgress;
  final bool? haveRequestToJoin;
  final List<User>? assignees;
  String? projectStatus; // Ensure projectStatus is declared here

  @override
  State<TaskDashBoard> createState() => _TaskDashBoardState();
}

class _TaskDashBoardState extends State<TaskDashBoard>
    with SingleTickerProviderStateMixin {
  final ProjectController _projectController = Get.put(ProjectController());
  int? userId;

  @override
  void initState() {
    super.initState();
    _loadUserId();
    // _projectController.fetchProject(widget.id!);
  }

  Future<void> _loadUserId() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      userId = int.parse(prefs.getString('user_id')!);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          NestedScrollView(
            headerSliverBuilder:
                (BuildContext context, bool innerBoxIsScrolled) {
              return [
                SliverAppBar(
                    backgroundColor: kPrimaryColor,
                    centerTitle: true,
                    pinned: true,
                    leading: backButton(),
                    title: MyText(
                      text: 'Project Details',
                      weight: FontWeight.w500,
                      size: 14,
                      color: kBlackColor2,
                    ),
                    actions: [
                      widget.ownerID == userId
                          ? Padding(
                              padding: const EdgeInsets.only(right: 5),
                              child: PopupMenuButton(
                                itemBuilder: (context) {
                                  return [
                                    PopupMenuItem(
                                      onTap: () async {
                                        Get.to(() => UpdateProject(
                                              projectID: widget.id!,
                                            ));
                                      },
                                      child: MyText(
                                        text: 'Edit Project',
                                        size: 12,
                                      ),
                                    ),
                                    PopupMenuItem(
                                      onTap: () {
                                        showDialog(
                                          context: context,
                                          builder: (BuildContext context) {
                                            return AlertDialog(
                                              title: Text('Confirm Delete'),
                                              content: Text(
                                                  'Are you sure you want to delete the project?'),
                                              actions: <Widget>[
                                                TextButton(
                                                  onPressed: () {
                                                    Navigator.of(context).pop();
                                                  },
                                                  child: Text('No'),
                                                ),
                                                TextButton(
                                                  onPressed: () {
                                                    _projectController
                                                        .deleteProject(
                                                            widget.id!);
                                                    Navigator.of(context).pop();
                                                    Navigator.of(context).pop();
                                                  },
                                                  child: Text('Yes'),
                                                ),
                                              ],
                                            );
                                          },
                                        );
                                      },
                                      child: MyText(
                                        text: 'Delete Project',
                                        size: 12,
                                      ),
                                    ),
                                  ];
                                },
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Icon(
                                  Icons.more_vert,
                                  color: kSecondaryColor,
                                  size: 30,
                                ),
                              ),
                            )
                          : SizedBox(),
                    ],
                    expandedHeight: 340,
                    flexibleSpace: ListView(
                      shrinkWrap: true,
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 110),
                          child: TaskDetails(
                            projectTitle: widget.projectTitle,
                            projectDesc: widget.projectDesc,
                            urgentProject: widget.urgentProject,
                            projectProgress: widget.projectProgress,
                            indicatorProgress: widget.indicatorProgress,
                            projectStatus:
                                widget.projectStatus, // Pass projectStatus here
                            persons: const [
                              'assets/images/user.png',
                              'assets/images/user.png',
                              'assets/images/user.png',
                            ],
                            description: widget.projectDesc,
                            timeLeft: '4 d, 56 m, 45 s',
                          ),
                        ),
                      ],
                    ),
                    bottom: PreferredSize(
                      preferredSize: const Size(0, 55),
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 15),
                        padding: const EdgeInsets.symmetric(vertical: 5),
                        decoration: BoxDecoration(
                          color: kSecondaryColor,
                          borderRadius: RadiusHandler.radius10,
                          boxShadow: [
                            BoxShadow(
                              color: kBlackColor.withOpacity(0.04),
                              offset: const Offset(2, 4),
                              blurRadius: 6,
                            ),
                          ],
                        ),
                      ),
                    ))
              ];
            },
            body: Tasks(projectId: widget.id!),
          ),
          // widget.haveRequestToJoin == true
          //     ? _buildAcceptRequestToJoin()
          //     : const SizedBox(),
        ],
      ),
    );
  }
}

// ignore: must_be_immutable
class TaskDetails extends StatelessWidget {
  TaskDetails({
    Key? key,
    this.projectTitle,
    this.description,
    this.projectStatus,
    this.urgentProject,
    this.timeLeft,
    this.projectProgress,
    this.persons,
    this.indicatorProgress,
    String? projectDesc,
  }) : super(key: key);
  String? projectTitle, description, timeLeft, projectStatus;
  int? projectProgress;
  bool? urgentProject;
  double? indicatorProgress = 0.0;
  Color? progressBarColor;
  List<String>? persons;

  String? progress;

  @override
  Widget build(BuildContext context) {
    String statusFormatted = "";
    if (projectStatus == "in_progress") {
      statusFormatted = "In Progress";
    } else if (projectStatus == "starting") {
      statusFormatted = "Starting";
    } else if (projectStatus == "completed") {
      statusFormatted = "Completed";
    }
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            MyText(
              text: '$projectTitle',
              weight: FontWeight.w500,
              size: 18,
              color: kSecondaryColor,
            ),
            Container(
              height: 22,
              width: 65,
              decoration: BoxDecoration(
                color: kSecondaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(50),
              ),
              child: Center(
                child: MyText(
                  text: statusFormatted,
                  size: 10,
                  color: kSecondaryColor,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(
          height: 10,
        ),
        ExpandableText(
          description!,
          expandText: 'see more',
          collapseText: 'see less',
          maxLines: 2,
          linkEllipsis: true,
          textAlign: TextAlign.start,
          linkColor: kSecondaryColor,
          style: const TextStyle(
            fontSize: 12,
            color: kDarkPurpleColor,
          ),
          animation: true,
          collapseOnTextTap: true,
        ),
        const SizedBox(
          height: 25,
        ),
        Row(
          children: [
            Expanded(
              flex: 7,
              child: Row(
                children: [
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      workingPersons(
                        persons![0],
                      ),
                      Positioned(
                        left: 25,
                        child: workingPersons(
                          persons![1],
                        ),
                      ),
                      Positioned(
                        left: 50,
                        child: workingPersons(
                          persons![2],
                        ),
                      ),
                    ],
                  ),
                  Container(
                    width: 55,
                  ),
                  // GestureDetector(
                  //   onTap: () => Get.to(const InviteEmployee()),
                  //   child: MyText(
                  //     text: 'Add more +',
                  //     size: 12,
                  //     color: kPurpleColor,
                  //   ),
                  // ),
                ],
              ),
            ),
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Image.asset(
                        kClock,
                        height: 15,
                      ),
                      MyText(
                        text: 'EST. Times',
                        size: 12,
                        paddingLeft: 10,
                      )
                    ],
                  ),
                  MyText(
                    paddingTop: 5,
                    text: '$timeLeft',
                    weight: FontWeight.w500,
                    color: kBlackColor2,
                    size: 12,
                  )
                ],
              ),
            ),
          ],
        ),
        const SizedBox(
          height: 15,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            MyText(
              text: 'Progress',
              size: 12,
              color: kBlackColor,
            ),
            MyText(
              text: '${getProgress(indicatorProgress!)}% complete',
              size: 12,
              color: getProgressBarColor(indicatorProgress!),
            ),
          ],
        ),
        const SizedBox(
          height: 10,
        ),
        LinearPercentIndicator(
          lineHeight: 7,
          percent: indicatorProgress!,
          alignment: MainAxisAlignment.center,
          padding: EdgeInsets.zero,
          barRadius: const Radius.circular(50),
          widgetIndicator: Card(
            shape: RadiusHandler.roundedRadius100,
            margin: const EdgeInsets.only(bottom: 0),
            color: kPrimaryColor,
            elevation: 4,
            shadowColor: kBlackColor.withOpacity(0.3),
            child: Container(
              width: 13,
              height: 13,
              decoration: BoxDecoration(
                color: getProgressBarColor(indicatorProgress!),
                border: Border.all(
                  width: 2.0,
                  color: kPrimaryColor,
                ),
                borderRadius: BorderRadius.circular(100),
              ),
            ),
          ),
          backgroundColor: const Color(0xffF4F4FF),
          progressColor: getProgressBarColor(indicatorProgress!),
        ),
      ],
    );
  }

  Widget workingPersons(String? img) {
    return Container(
      padding: const EdgeInsets.all(2.0),
      decoration: BoxDecoration(
        color: kPrimaryColor,
        borderRadius: RadiusHandler.radius100,
      ),
      child: ClipRRect(
        borderRadius: RadiusHandler.radius100,
        child: Image.asset(
          '$img',
          height: 42,
          width: 42,
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  String? getProgress(double indicatorProgress) {
    int? currentProgress;
    indicatorProgress = indicatorProgress * 100;
    currentProgress = indicatorProgress.toInt();
    progress = currentProgress.toString();
    return progress;
  }

  Color? getProgressBarColor(double indicatorProgress) {
    if (indicatorProgress < 0.5) {
      progressBarColor = kRedColor;
    } else if (indicatorProgress == 0.5 && indicatorProgress < 1.0) {
      progressBarColor = kYellowColor;
    } else if (indicatorProgress == 1.0) {
      progressBarColor = kGreenColor;
    }
    return progressBarColor;
  }
}

extension StringCapitalization on String {
  String get capitalizeFirst {
    if (this.isEmpty) return '';
    return this[0].toUpperCase() + substring(1);
  }
}
