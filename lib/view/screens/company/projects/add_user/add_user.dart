import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_management_app/controller/chat_controller/chat_head_controller.dart';
import 'package:task_management_app/controller/login_controller/login_controller.dart';
import 'package:task_management_app/view/widget/back_button.dart';

class ConnectedUsersScreen extends StatefulWidget {
  final bool fromAddTask;
  final List<int> assignedUserIds;

  const ConnectedUsersScreen({
    Key? key,
    this.fromAddTask = false,
    required this.assignedUserIds,
  }) : super(key: key);

  @override
  State<ConnectedUsersScreen> createState() => _ConnectedUsersScreenState();
}

class _ConnectedUsersScreenState extends State<ConnectedUsersScreen> {
  final ChatHeadController controller = Get.find<ChatHeadController>();
  final LoginController loginController = Get.find<LoginController>();

  @override
  void initState() {
    super.initState();
    controller.fetchProjectUsers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: backButton(context),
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
                controller.searchProjectConnections(value);
              },
            ),
          ),
          Expanded(
            child: Obx(() {
              if (controller.searchResultsProject.isEmpty) {
                return Center(child: Text('No connections found'));
              }

              return ListView.builder(
                itemCount: controller.searchResultsProject.length,
                itemBuilder: (context, index) {
                  if (index >= controller.searchResultsProject.length) {
                    return SizedBox
                        .shrink(); // Return an empty widget if index is out of bounds
                  }

                  var data = controller.searchResultsProject[index];

                  return GestureDetector(
                    onTap: () {
                      controller.toggleUserSelection(data.userID);
                    },
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundImage: data.profileImage != null
                            ? NetworkImage(
                                'https://app.asqa-tasko.com/${data.profileImage!}')
                            : AssetImage('assets/images/profile_icon.png')
                                as ImageProvider,
                      ),
                      title: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('${data.name} ${data.lastName}'),
                          Text(
                            '${data.email}',
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                        ],
                      ),
                      trailing: Obx(() => Icon(
                            controller.selectedUserIds.contains(data.userID)
                                ? Icons.check_box
                                : Icons.check_box_outline_blank,
                            color:
                                controller.selectedUserIds.contains(data.userID)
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
    );
  }
}
