import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_management_app/controller/company_controller/task_controller/task_controller.dart';
import 'package:task_management_app/model/task_model/task_model.dart'; // Assuming this import is correct

class CommentsWidget extends StatelessWidget {
  final TaskController _taskController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Comments'),
      ),
      body: Obx(
        () => _taskController.isLoading.value
            ? Center(child: CircularProgressIndicator())
            : _taskController.comments.isEmpty
                ? Center(child: Text('No comments'))
                : ListView.builder(
                    itemCount: _taskController.comments.length,
                    itemBuilder: (context, index) {
                      CommentModel comment = _taskController.comments[index];
                      return ListTile(
                        leading: CircleAvatar(
                          backgroundImage: AssetImage('assets/images/user.png'),
                        ),
                        title: Text(comment.user?.name ?? 'Unknown'),
                        subtitle:
                            Text(comment.user != null ? 'User' : 'Unassigned'),
                        trailing: Text(comment.createdAt.toString()),
                      );
                    },
                  ),
      ),
    );
  }
}
