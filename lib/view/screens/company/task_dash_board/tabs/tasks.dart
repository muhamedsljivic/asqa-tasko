import 'package:task_management_app/controller/company_controller/task_controller/task_controller.dart';
import 'package:task_management_app/constant/app_colors.dart';
import 'package:task_management_app/constant/app_styling.dart';
import 'package:task_management_app/view/screens/company/projects/add_project/add_project.dart';
import 'package:task_management_app/view/screens/company/task_dash_board/tabs/detailed_task.dart';
import 'package:task_management_app/view/widget/my_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Tasks extends StatefulWidget {
  final int? projectId; // Accept projectId

  const Tasks({Key? key, this.projectId}) : super(key: key);

  @override
  State<Tasks> createState() => _TasksState();
}

class _TasksState extends State<Tasks> {
  late TaskController taskController;
  @override
  void initState() {
    super.initState();
    taskController = Get.put(TaskController());
    taskController.fetchTasks(widget.projectId);
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<TaskController>(
      init: TaskController(),
      builder: (controller) {
        return CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.only(
                  bottom: 30,
                  left: 15,
                  right: 15,
                  top: 40,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    MyText(
                      weight: FontWeight.w500,
                      text: 'Task to do',
                    ),
                    InkWell(
                      onTap: () async {
                        await _showAddTaskDialog(context, controller);
                      },
                      child: Text("Add new task"),
                    ),
                  ],
                ),
              ),
            ),
            Obx(() {
              if (controller.isLoading.value) {
                return SliverToBoxAdapter(
                  child: Center(
                    child: CircularProgressIndicator(),
                  ),
                );
              } else if (controller.getTasks.isEmpty) {
                return SliverToBoxAdapter(
                  child: Center(
                    child: Text("No tasks available"),
                  ),
                );
              } else {
                return SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        var data = controller.getTasks[index];
                        return tasksTiles(
                          data.name,
                          data.isSelected,
                          index,
                        );
                      },
                      childCount: controller.getTasks.length,
                    ),
                  ),
                );
              }
            }),
          ],
        );
      },
    );
  }

  Future<void> _showAddTaskDialog(
      BuildContext context, TaskController controller) async {
    TextEditingController taskNameController = TextEditingController();
    final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

    return showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        content: Stack(
          clipBehavior: Clip.none,
          children: <Widget>[
            Positioned(
              right: -40,
              top: -40,
              child: InkResponse(
                onTap: () {
                  Navigator.of(context).pop();
                },
                child: const CircleAvatar(
                  backgroundColor: Colors.red,
                  child: Icon(Icons.close),
                ),
              ),
            ),
            Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: TextFormField(
                      controller: taskNameController,
                      decoration: const InputDecoration(labelText: 'Task Name'),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter a task name';
                        }
                        return null;
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: ElevatedButton(
                      child: const Text('Add Task'),
                      onPressed: () {
                        if (taskNameController.text.isNotEmpty) {
                          controller.addTask(taskNameController.text,
                              "Description", widget.projectId!);
                          Navigator.of(context).pop();
                        }
                      },
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget tasksTiles(String taskName, bool isSelected, int index) {
    return GetBuilder<TaskController>(
      init: TaskController(),
      builder: (controller) {
        return GestureDetector(
          onTap: () {
            Get.to(() => DetailedTask(
                  taskTitle: taskName,
                  id: index,
                  assignees: [],
                  haveRequestToJoin: true,
                  indicatorProgress: 0.5,
                  taskDesc: "Desc",
                  taskProgress: 1,
                  urgentTask: true,
                ));

            print('a');
          },
          child: Container(
            margin: const EdgeInsets.only(bottom: 15),
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              borderRadius: RadiusHandler.radius10,
              color: kPrimaryColor,
              boxShadow: [
                BoxShadow(
                  offset: const Offset(2, 2),
                  color: kBlackColor.withOpacity(0.04),
                  blurRadius: 6,
                ),
              ],
            ),
            child: Row(
              children: [
                Checkbox(
                  value: isSelected,
                  onChanged: (value) {
                    controller.selectTasksToDo(taskName, isSelected, index);
                  },
                  activeColor: kSecondaryColor,
                  checkColor: kPrimaryColor,
                  side: const BorderSide(
                    color: kSecondaryColor,
                    width: 2.0,
                  ),
                ),
                Expanded(
                  flex: 8,
                  child: MyText(
                    text: taskName,
                    color: kBlackColor2,
                    paddingRight: 15,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
