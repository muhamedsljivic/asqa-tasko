import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_management_app/controller/company_controller/task_controller/task_controller.dart';

class EditTaskScreen extends StatefulWidget {
  final int taskId;
  final String? taskTitle;
  final String? taskDesc;
  final List<String>? assignees;

  EditTaskScreen({
    Key? key,
    required this.taskId,
    this.taskTitle,
    this.taskDesc,
    this.assignees,
  }) : super(key: key);

  @override
  _EditTaskScreenState createState() => _EditTaskScreenState();
}

class _EditTaskScreenState extends State<EditTaskScreen> {
  final TaskController _taskController = Get.put(TaskController());
  final TextEditingController _taskTitleController = TextEditingController();
  final TextEditingController _taskDescController = TextEditingController();
  final List<String> _selectedAssignees = [];

  @override
  void initState() {
    super.initState();
    _taskTitleController.text = widget.taskTitle ?? '';
    _taskDescController.text = widget.taskDesc ?? '';
    _selectedAssignees.addAll(widget.assignees ?? []);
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
        child: Column(
          children: [
            TextField(
              controller: _taskTitleController,
              decoration: InputDecoration(labelText: 'Task Title'),
            ),
            TextField(
              controller: _taskDescController,
              decoration: InputDecoration(labelText: 'Task Description'),
              maxLines: 4,
            ),
            SizedBox(height: 10),
            Text('Assignees'),
            Wrap(
              spacing: 10,
              children: _taskController.allEmployees.map((user) {
                return ChoiceChip(
                  label: Text(user.name),
                  selected: _selectedAssignees.contains(user.name),
                  onSelected: (selected) {
                    setState(() {
                      if (selected) {
                        _selectedAssignees.add(user.name);
                      } else {
                        _selectedAssignees.remove(user.name);
                      }
                    });
                  },
                );
              }).toList(),
            ),
            Spacer(),
            ElevatedButton(
              onPressed: () {
                // _taskController.updateTask(
                //   widget.taskId,
                //   _taskTitleController.text,
                //   _taskDescController.text,
                //   _selectedAssignees,
                // );
                Navigator.of(context).pop();
              },
              child: Text('Save'),
            ),
          ],
        ),
      ),
    );
  }
}
