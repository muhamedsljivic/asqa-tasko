import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_management_app/controller/company_controller/task_controller/task_controller.dart';
import 'package:task_management_app/model/task_model/task_model.dart';

class EditTaskScreen extends StatefulWidget {
  final int taskId;

  EditTaskScreen({
    Key? key,
    required this.taskId,
  }) : super(key: key);

  @override
  _EditTaskScreenState createState() => _EditTaskScreenState();
}

class _EditTaskScreenState extends State<EditTaskScreen> {
  final TaskController _taskController = Get.put(TaskController());
  final TextEditingController _taskTitleController = TextEditingController();
  final TextEditingController _taskDescController = TextEditingController();
  UserModel? _selectedAssignee;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance?.addPostFrameCallback((_) {
      _taskController.fetchTaskDetails(widget.taskId);
    });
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
        title: Text('Edit Task'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Obx(() {
          if (_taskController.isLoading.value) {
            return Center(child: CircularProgressIndicator());
          } else {
            TaskModel? task = _taskController.tasks.firstWhereOrNull((task) => task.taskID == widget.taskId);
            if (task == null) {
              return Center(child: Text('Task not found.'));
            }
            _taskTitleController.text = task.name;
            _taskDescController.text = task.description;
            _selectedAssignee = task.assignee;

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
                        TextField(
                          controller: _taskTitleController,
                          decoration: InputDecoration(
                            labelText: 'Task Title',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
                        SizedBox(height: 10),
                        TextField(
                          controller: _taskDescController,
                          decoration: InputDecoration(
                            labelText: 'Task Description',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          maxLines: 4,
                        ),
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
                          'Assignees',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 10),
                        DropdownButton<UserModel>(
                          isExpanded: true,
                          value: _selectedAssignee,
                          items: task.assignees.map((user) {
                            return DropdownMenuItem<UserModel>(
                              value: user,
                              child: Text(user.name),
                            );
                          }).toList(),
                          onChanged: (UserModel? newValue) {
                            setState(() {
                              _selectedAssignee = newValue;
                            });
                          },
                          hint: Text('Select Assignee'),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    _taskController.updateTask(
                      widget.taskId,
                      _taskTitleController.text,
                      _taskDescController.text,
                      assigneeId: _selectedAssignee?.id, // Pass the selected assignee ID
                    );
                    Navigator.of(context).pop();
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
