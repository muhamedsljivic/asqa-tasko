import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_management_app/controller/company_controller/task_controller/task_controller.dart';
import 'package:task_management_app/controller/project_controller/project_controller.dart';
import 'package:task_management_app/model/task_model/task_model.dart';
import 'package:task_management_app/view/widget/back_button.dart';

class EditTaskScreen extends StatefulWidget {
  final int taskId;
  final int projectId;

  EditTaskScreen({
    Key? key,
    required this.taskId,
    required this.projectId,
  }) : super(key: key);

  @override
  _EditTaskScreenState createState() => _EditTaskScreenState();
}

class _EditTaskScreenState extends State<EditTaskScreen> {
  final TaskController _taskController = Get.put(TaskController());
  final ProjectController _projectController = Get.put(ProjectController());
  final TextEditingController _taskTitleController = TextEditingController();
  final TextEditingController _taskDescController = TextEditingController();
  RxInt? _selectedAssigneeId = 0.obs;

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  void fetchData() async {
    await _projectController.fetchProject(widget.projectId);
    // await _taskController.fetchTaskDetails(widget.taskId);
    TaskModel? task = await _taskController.tasks
        .firstWhereOrNull((task) => task.taskID == widget.taskId);
    print(task!.name);
    // ignore: unnecessary_null_comparison
    if (task != null) {
      _taskTitleController.text = task.name;
      _taskDescController.text = task.description;
      _selectedAssigneeId!.value = task.assigneeId ?? 0;
      _taskController.selectedStatus.value = task.status;
    }
  }

  @override
  void dispose() {
    _taskTitleController.dispose();
    _taskDescController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: backButton(context),
        title: Text('Edit Task'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Obx(() {
          if (_taskController.isLoading.value) {
            return Center(child: CircularProgressIndicator());
          } else {
            TaskModel? task = _taskController.tasks
                .firstWhereOrNull((task) => task.taskID == widget.taskId);
            if (task == null) {
              return Center(child: Text('Task not found.'));
            }
            _taskTitleController.text = task.name;
            _taskDescController.text = task.description;

            return ListView(
              children: [
                Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Task Details',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 10),
                        TextFormField(
                          controller: _taskTitleController,
                          decoration: InputDecoration(
                            labelText: 'Task Title',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          enabled: false,
                        ),
                        SizedBox(height: 10),
                        TextFormField(
                          controller: _taskDescController,
                          readOnly: true,
                          decoration: InputDecoration(
                            labelText: 'Task Description',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          maxLines: 4,
                          enabled: false,
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 10),
                Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Task Status',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 10),
                        Obx(() {
                          if (_taskController.selectedStatus.value != "") {
                            return DropdownButton<String>(
                              isExpanded: true,
                              underline: SizedBox(),
                              value: _taskController.selectedStatus.value,
                              items: ['starting', 'in_progress', 'completed']
                                  .map((status) => DropdownMenuItem(
                                        value: status,
                                        child: Text(_taskController
                                            .getReadableStatus(status)),
                                      ))
                                  .toList(),
                              onChanged: (String? value) {
                                if (value != null) {
                                  _taskController.selectedStatus.value = value;
                                }
                              },
                            );
                          } else {
                            return SizedBox();
                          }
                        }),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 16),
                Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Assignee',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 10),
                        Obx(() {
                          return DropdownButton<int>(
                            isExpanded: true,
                            value: _selectedAssigneeId?.value == 0
                                ? null
                                : _selectedAssigneeId?.value,
                            items: _projectController.assignees.map((user) {
                              return DropdownMenuItem<int>(
                                value: user.id,
                                child: Text(user.name),
                              );
                            }).toList(),
                            onChanged: (int? userId) {
                              _selectedAssigneeId?.value = userId ?? 0;
                            },
                            hint: Text('Select Assignee'),
                          );
                        }),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () async {
                    // Find the selected user from _projectController.assignees
                    User? selectedUser = _projectController.assignees
                        .firstWhereOrNull(
                            (user) => user.id == _selectedAssigneeId?.value);
                    if (selectedUser != null) {
                      await _taskController.updateTask(
                        widget.taskId,
                        _taskTitleController.text,
                        _taskDescController.text,
                        _selectedAssigneeId?.value ?? 0,
                        _taskController.selectedStatus.value,
                      );
                      await _projectController.fetchProjects();
                      // Get.snackbar('Success', 'Task updated successfully',
                      //     snackPosition: SnackPosition.BOTTOM,
                      //     backgroundColor: Colors.green,
                      //     colorText: Colors.white);
                    } else {
                      Get.snackbar('Error', 'You have to select a user');
                    }
                  },
                  child: Text('Save'),
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ],
            );
          }
        }),
      ),
    );
  }
}
