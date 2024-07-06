import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_management_app/controller/chat_controller/chat_head_controller.dart';
<<<<<<< HEAD
import 'package:task_management_app/view/widget/back_button.dart';
=======
import 'package:task_management_app/model/task_model/task_model.dart';
>>>>>>> ce2729d1f8086347d404c1abccef951c676966c2

class ConnectedUsersScreen extends StatelessWidget {
  final bool fromAddTask;
  final List<int> assignedUserIds;

  const ConnectedUsersScreen({
    Key? key,
    this.fromAddTask = false,
    required this.assignedUserIds,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final ChatHeadController controller = Get.find<ChatHeadController>();
    controller.selectedUserIds.assignAll(assignedUserIds); // Set initial selection

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        // leading: backButton(),
        title: Text(
          'Connected Users',
          style: TextStyle(color: Colors.blue),
        ),
      ),
      body: Column(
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
                        backgroundImage: data.profileImage != null
                            ? NetworkImage(data.profileImage!)
                            : AssetImage('assets/images/default_profile.png')
                                as ImageProvider,
                      ),
                      title: Text('${data.name} ${data.lastName}'),
                      trailing: Obx(() => Icon(
                            controller.selectedUserIds.contains(data.userID)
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
            }),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.back(result: controller.selectedUserIds.toList());
        },
        child: Icon(Icons.check),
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
