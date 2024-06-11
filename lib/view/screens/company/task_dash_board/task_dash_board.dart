import 'package:task_management_app/controller/project_controller/project_controller.dart';
import 'package:task_management_app/view/screens/company/projects/update_project/update_project.dart';
import 'package:task_management_app/view/screens/company/task_dash_board/tabs/comments.dart';
import 'package:task_management_app/view/screens/company/task_dash_board/tabs/tasks.dart';
import 'package:task_management_app/constant/app_colors.dart';
import 'package:task_management_app/constant/app_images.dart';
import 'package:task_management_app/constant/app_styling.dart';
import 'package:task_management_app/view/widget/back_button.dart';
import 'package:task_management_app/view/widget/my_button.dart';
import 'package:task_management_app/view/widget/my_text.dart';
import 'package:expandable_text/expandable_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:percent_indicator/percent_indicator.dart';

// ignore: must_be_immutable
class TaskDashBoard extends StatefulWidget {
  TaskDashBoard({
    Key? key,
    this.id,
    this.projectTitle,
    this.projectDesc, // Dodano
    this.urgentProject = false,
    this.projectProgress,
    this.indicatorProgress,
    this.haveRequestToJoin = false,
    this.assignees,
  }) : super(key: key);

  int? id;
  String? projectTitle;
  String? projectDesc; // Dodano
  int? projectProgress;
  bool? urgentProject;
  double? indicatorProgress = 0.0;
  bool? haveRequestToJoin;
  List<String>? assignees;

  @override
  State<TaskDashBoard> createState() => _TaskDashBoardState();
}

class _TaskDashBoardState extends State<TaskDashBoard>
    with SingleTickerProviderStateMixin {
  final List<String>? tabs = ['Task', 'Comment'];

  List<Widget>? tabsData;
  late int projectId;

  int? currentIndex = 0;
  TabController? _controller;
  final ProjectController _projectController = Get.put(ProjectController());

  @override
  void initState() {
    super.initState();
    projectId = widget.id!;
    print('Assignees u TaskDashBoard: ${widget.assignees}');
    _controller = TabController(
      length: tabs!.length,
      vsync: this,
      initialIndex: currentIndex!,
    );
    _controller!.addListener(() {
      setState(() {
        currentIndex = _controller!.index;
      });
    });
    tabsData = [
      Tasks(projectId: projectId),
      const Comments(),
    ];
  }

  @override
  void dispose() {
    _controller!.dispose();
    super.dispose();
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
                    Padding(
                      padding: const EdgeInsets.only(right: 5),
                      child: PopupMenuButton(
                        itemBuilder: (context) {
                          return [
                            PopupMenuItem(
                              child: GestureDetector(
                                onTap: () async {
                                  _projectController.fetchProject(projectId);
                                  Get.to(
                                    () => UpdateProject(
                                      projectID: projectId,
                                    ),
                                  );
                                },
                                child: MyText(
                                  text: 'Edit Project',
                                  size: 12,
                                ),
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
                                                .deleteProject(projectId);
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
                            // PopupMenuItem(
                            //   child: GestureDetector(
                            //     onTap: () {
                            //       Get.back();
                            //       Get.to(
                            //         () => const GiveRating(),
                            //       );
                            //     },
                            //     child: MyText(
                            //       text: 'Rated',
                            //       size: 12,
                            //     ),
                            //   ),
                            // ),
                          ];
                        },
                        shape: RadiusHandler.roundedRadius10,
                        child: const Icon(
                          Icons.more_vert,
                          color: kSecondaryColor,
                          size: 30,
                        ),
                      ),
                    ),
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
                          projectDesc: widget.projectDesc, // Dodano
                          urgentProject: widget.urgentProject,
                          projectProgress: widget.projectProgress,
                          indicatorProgress: widget.indicatorProgress,
                          persons: const [
                            'assets/images/dummy_chat/ademir.jpg',
                            'assets/images/dummy_chat/halil.jpg',
                            'assets/images/dummy_chat/amer.jpg',
                          ],
                          description: widget.projectDesc, // Promijenjeno
                          timeLeft: '4 d, 56 m, 45 s',
                        ),
                      ),
                    ],
                  ),
                  bottom: PreferredSize(
                    preferredSize: const Size(0, 55),
                    child: Column(
                      children: [
                        Theme(
                          data: Theme.of(context).copyWith(
                            highlightColor: Colors.transparent,
                            splashColor: Colors.transparent,
                          ),
                          child: Container(
                            margin: const EdgeInsets.symmetric(horizontal: 15),
                            padding: const EdgeInsets.symmetric(vertical: 5),
                            decoration: BoxDecoration(
                              color: kPrimaryColor,
                              borderRadius: RadiusHandler.radius10,
                              boxShadow: [
                                BoxShadow(
                                  color: kBlackColor.withOpacity(0.04),
                                  offset: const Offset(2, 4),
                                  blurRadius: 6,
                                ),
                              ],
                            ),
                            child: TabBar(
                              padding: EdgeInsets.zero,
                              labelPadding:
                                  const EdgeInsets.symmetric(horizontal: 5),
                              controller: _controller,
                              indicatorColor: Colors.transparent,
                              tabs: List.generate(
                                tabs!.length,
                                (index) => Container(
                                  height: 40,
                                  width: Get.width,
                                  decoration: BoxDecoration(
                                    borderRadius: RadiusHandler.radius10,
                                    color: currentIndex == index
                                        ? kSecondaryColor
                                        : kPrimaryColor,
                                  ),
                                  child: Center(
                                    child: MyText(
                                      color: currentIndex == index
                                          ? kPrimaryColor
                                          : kSecondaryColor,
                                      text: tabs![index],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ];
            },
            body: TabBarView(
              physics: const BouncingScrollPhysics(),
              controller: _controller,
              children: tabsData!,
            ),
          ),
          widget.haveRequestToJoin == true
              ? acceptRequestToJoin()
              : const SizedBox(),
        ],
      ),
    );
  }

  Widget acceptRequestToJoin() {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        width: Get.width,
        height: 80,
        padding: const EdgeInsets.symmetric(horizontal: 15),
        decoration: BoxDecoration(
          color: kPrimaryColor,
          boxShadow: [
            BoxShadow(
              offset: const Offset(0, -4),
              color: kBlackColor.withOpacity(0.04),
              blurRadius: 10,
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: MyButton(
                onPressed: () {},
                height: 42,
                text: 'Accept',
                textSize: 14,
                weight: FontWeight.w400,
              ),
            ),
            const SizedBox(
              width: 15,
            ),
            Expanded(
              child: Container(
                height: 42,
                decoration: BoxDecoration(
                  borderRadius: RadiusHandler.radius10,
                  border: Border.all(
                    color: kBorderColor,
                    width: 1.0,
                  ),
                ),
                child: Center(
                  child: MyText(
                    text: 'Cancel',
                    color: kSecondaryColor,
                  ),
                ),
              ),
            ),
          ],
        ),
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
    this.urgentProject = false,
    this.timeLeft,
    this.projectProgress,
    this.persons,
    this.indicatorProgress,
    String? projectDesc,
  }) : super(key: key);
  String? projectTitle, description, timeLeft;
  int? projectProgress;
  bool? urgentProject;
  double? indicatorProgress = 0.0;
  Color? progressBarColor;
  List<String>? persons;

  String? progress;

  @override
  Widget build(BuildContext context) {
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
                color: urgentProject!
                    ? kRedColor.withOpacity(0.1)
                    : kSecondaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(50),
              ),
              child: Center(
                child: MyText(
                  text: urgentProject! ? 'Urgent' : 'Ongoing',
                  size: 10,
                  color: urgentProject! ? kRedColor : kSecondaryColor,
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
                        text: 'EST. Time',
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
