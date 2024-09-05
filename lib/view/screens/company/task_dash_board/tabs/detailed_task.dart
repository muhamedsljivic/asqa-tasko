import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:task_management_app/controller/profile_controller/profile_controller.dart';
import 'package:task_management_app/model/task_model/task_model.dart';
import 'package:task_management_app/view/screens/bottom_nav_bar/bottom_nav_bar.dart';
import 'package:task_management_app/constant/app_colors.dart';
import 'package:task_management_app/constant/app_styling.dart';
import 'package:task_management_app/view/screens/company/task_dash_board/tabs/comments.dart';
import 'package:task_management_app/view/screens/company/task_dash_board/tabs/editTask.dart';
import 'package:task_management_app/view/widget/back_button.dart';
import 'package:task_management_app/view/widget/my_text.dart';
import 'package:expandable_text/expandable_text.dart';
import 'package:get/get.dart';
import 'package:task_management_app/controller/company_controller/task_controller/task_controller.dart';
import 'package:task_management_app/controller/login_controller/login_controller.dart';
import 'package:task_management_app/view/widget/claim_reward.dart';

// ignore: must_be_immutable
class DetailedTask extends StatefulWidget {
  DetailedTask({
    Key? key,
    this.id,
    this.projectID,
    this.taskTitle,
    this.taskDesc,
    this.taskStatus,
    this.assigneTo,
    this.urgentTask = false,
    this.assignees,
    required this.comments,
  }) : super(key: key);

  int? id;
  int? assigneTo;
  int? projectID;
  String? taskTitle;
  String? taskDesc;
  String? taskStatus;
  bool? urgentTask;
  List<String>? assignees;
  List<CommentModel> comments;

  @override
  State<DetailedTask> createState() => _DetailedTaskState();
}

class _DetailedTaskState extends State<DetailedTask>
    with SingleTickerProviderStateMixin {
  late int taskId;
  final TaskController _taskController = Get.put(TaskController());
  final TextEditingController _commentController = TextEditingController();
  final LoginController loginController = Get.find<LoginController>();
  int? userId;

  final profileController = Get.find<ProfileController>();

  @override
  void initState() {
    super.initState();
    if (widget.id != null) {
      taskId = widget.id!;
    } else {
      taskId = -1;
    }
    _taskController.fetchComments(taskId);
    _loadUserId();
  }

  Future<void> _loadUserId() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      userId = int.parse(prefs.getString('user_id')!);
    });
    print(userId);
    print(widget.assigneTo);
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kPrimaryColor,
        centerTitle: true,
        leading: backButton(context),
        title: MyText(
          text: 'Task Details',
          weight: FontWeight.w500,
          size: 14,
          color: kBlackColor2,
        ),
        actions: [
          PopupMenuButton(
            icon: Icon(
              Icons.more_vert,
              color: kSecondaryColor,
            ),
            itemBuilder: (context) {
              return [
                PopupMenuItem(
                  onTap: () {
                    Future.delayed(
                      const Duration(),
                      () => Get.to(() => EditTaskScreen(
                          taskId: taskId, projectId: widget.projectID!)),
                    );
                  },
                  child: MyText(
                    text: 'Edit Task',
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
                          content:
                              Text('Are you sure you want to delete the task?'),
                          actions: <Widget>[
                            TextButton(
                              onPressed: () {
                                Navigator.of(context)
                                    .pop(); // Zatvori dijalog bez brisanja
                              },
                              child: Text('No'),
                            ),
                            TextButton(
                              onPressed: () async {
                                Navigator.of(context)
                                    .pop(); // Zatvori dijalog prije brisanja

                                // Pozovi deleteTask metodu i sačekaj rezultat
                                bool isDeleted =
                                    await _taskController.deleteTask(taskId);

                                if (isDeleted) {
                                  // Vraćanje na početni ekran nakon uspješnog brisanja
                                  Get.to(() => BottomNavBar());
                                }
                              },
                              child: Text('Yes'),
                            ),
                          ],
                        );
                      },
                    );
                  },
                  child: MyText(
                    text: 'Delete Task',
                    size: 12,
                  ),
                ),
              ];
            },
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding:
                  const EdgeInsets.only(top: 20), // Adjust padding as needed
              child: TaskDetails(
                taskTitle: widget.taskTitle,
                taskDesc: widget.taskDesc,
                urgentTask: widget.urgentTask,
                taskStatus: widget.taskStatus,
                persons: const [
                  'assets/images/user.png',
                  'assets/images/user.png',
                  'assets/images/user.png',
                ],
                description: widget.taskDesc,
                timeLeft: '4 d, 56 m, 45 s',
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Container(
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
                child: Center(
                  child: MyText(
                    color: kSecondaryColor,
                    text: 'Comments',
                    weight: FontWeight.w500,
                    size: 16,
                  ),
                ),
              ),
            ),
            Expanded(
              child: Obx(() => _taskController.comments.isEmpty
                  ? Center(
                      child: MyText(
                        text: 'No comments',
                        weight: FontWeight.w500,
                        size: 16,
                      ),
                    )
                  : ListView.builder(
                      reverse: true,
                      itemCount: _taskController.comments.length +
                          (_taskController.hasMoreComments.value ? 1 : 0),
                      itemBuilder: (context, index) {
                        if (index == _taskController.comments.length) {
                          // Zadnji item - Load More gumb
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            child: Center(
                              child: ElevatedButton(
                                onPressed: () =>
                                    _taskController.loadMoreComments(taskId),
                                child: _taskController.isLoadingMore.value
                                    ? CircularProgressIndicator()
                                    : Text('Load More'),
                              ),
                            ),
                          );
                        }

                        final comment = _taskController.comments[index];
                        print(
                            'IMAGES FOR USER ${comment.user?.name} https://app.asqa-tasko.com/${comment.user?.profilePicture}');
                        return CommentsCards(
                          profileImage: comment.user?.profilePicture != null
                              ? '${comment.user?.profilePicture}'
                              : 'assets/images/user.png',
                          // profileImage: 'assets/images/user.png',
                          name:
                              '${comment.user?.name} ${comment.user?.lastName}',
                          status: comment.user?.email,
                          time: comment.createdAt,
                          haveMedia: false,
                          comment: comment.content,
                          haveReplies: false,
                        );
                      },
                    )),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _commentController,
                      decoration: InputDecoration(
                        hintText: 'Type your comment...',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.send, color: kSecondaryColor),
                    onPressed: () async {
                      if (loginController.userCredits.value < 50) {
                        showClaimReward(context);
                      } else {
                        _taskController.addComment(
                            taskId, _commentController.text);
                        profileController.userCredits.value -= 50;

                        await profileController.addCredits(-50);
                        _commentController.clear();
                      }
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// TaskDetails widget
// ignore: must_be_immutable
class TaskDetails extends StatelessWidget {
  TaskDetails({
    Key? key,
    this.taskTitle,
    this.description,
    this.urgentTask = false,
    this.taskStatus,
    this.timeLeft,
    this.taskProgress,
    this.persons,
    this.indicatorProgress,
    String? taskDesc,
  }) : super(key: key);
  String? taskTitle, description, timeLeft, taskStatus;
  int? taskProgress;
  bool? urgentTask;
  double? indicatorProgress = 0.0;
  Color? progressBarColor;
  List<String>? persons;

  // String? progress;

  @override
  Widget build(BuildContext context) {
    String statusFormatted = "";
    if (taskStatus == "in_progress") {
      statusFormatted = "In Progress";
    } else if (taskStatus == "starting") {
      statusFormatted = "Starting";
    } else if (taskStatus == "completed") {
      statusFormatted = "Completed";
    }
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            MyText(
              text: '$taskTitle',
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
        Container(
          alignment: Alignment.centerLeft,
          child: ExpandableText(
            description!,
            expandText: 'see more',
            collapseText: 'see less',
            maxLines: 2,
            linkEllipsis: true,
            textAlign: TextAlign.left,
            linkColor: kSecondaryColor,
            style: const TextStyle(
              fontSize: 12,
              color: kDarkPurpleColor,
            ),
            animation: true,
            collapseOnTextTap: true,
          ),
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
                      // Image.asset(
                      //   kClock,
                      //   height: 15,
                      // ),
                      // MyText(
                      //   text: 'EST. Time',
                      //   size: 12,
                      //   paddingLeft: 10,
                      // )
                    ],
                  ),
                  // MyText(
                  //   paddingTop: 5,
                  //   text: '$timeLeft',
                  //   weight: FontWeight.w500,
                  //   color: kBlackColor2,
                  //   size: 12,
                  // )
                ],
              ),
            ),
          ],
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
}
