import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_management_app/controller/chat_controller/chat_head_controller.dart';
import 'package:task_management_app/controller/project_controller/project_controller.dart';

class UpdateUser extends StatelessWidget {
  final bool fromAddTask;
  final List<User> assignedUsers;

  const UpdateUser(
      {Key? key, this.fromAddTask = false, required this.assignedUsers})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Connected Users',
          style: TextStyle(color: Colors.blue),
        ),
      ),
      body: GetBuilder<ChatHeadController>(
        init: ChatHeadController(),
        builder: (controller) {
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search Connections...',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onChanged: (value) {
                    controller.searchChatHeads(value);
                  },
                ),
              ),
              Expanded(
                child: Obx(() {
                  if (!fromAddTask) {
                    return ListView.builder(
                      itemCount: controller.searchResults.length,
                      itemBuilder: (context, index) {
                        var data = controller.searchResults[index];

                        return GestureDetector(
                          onTap: () {
                            controller.toggleUserSelection(data.userID);
                          },
                          child: ListTile(
                            leading: CircleAvatar(
                                // TODO: Add profile image logic here if needed
                                // backgroundImage: AssetImage(data.profileImage!),
                                ),
                            title: Text('${data.name} ${data.lastName}'),
                            trailing: Obx(() => Icon(
                                  controller.selectedUserIds
                                          .contains(data.userID)
                                      ? Icons.check_box
                                      : Icons.check_box_outline_blank,
                                  color: controller.selectedUserIds
                                          .contains(data.userID)
                                      ? Colors.blue
                                      : null,
                                )),
                          ),
                        );
                      },
                    );
                  } else {
                    return ListView.builder(
                      itemCount: assignedUsers.length,
                      itemBuilder: (context, index) {
                        final user = assignedUsers[index];
                        return ListTile(
                          title: Text(user.name),
                          subtitle: Text(user.email),
                        );
                      },
                    );
                  }
                }),
              ),
            ],
          );
        },
      ),
      bottomNavigationBar: BottomAppBar(
        child: ElevatedButton(
          onPressed: () {
            Get.back();
          },
          child: Text('Confirm'),
        ),
      ),
    );
  }
}
