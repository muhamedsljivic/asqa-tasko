import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_management_app/controller/chat_controller/chat_head_controller.dart';
import 'package:task_management_app/view/widget/back_button.dart';

class ConnectedUsersScreen extends StatelessWidget {
  const ConnectedUsersScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: backButton(),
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
                  return ListView.builder(
                    itemCount: controller.searchResults.length,
                    itemBuilder: (context, index) {
                      var data = controller.searchResults[index];
                      return GestureDetector(
                        onTap: () {
                          print(data.userID);
                        },
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundImage: AssetImage(data.profileImage!),
                          ),
                          title: Text('${data.name} ${data.lastName}'),
                        ),
                      );
                    },
                  );
                }),
              ),
            ],
          );
        },
      ),
    );
  }
}
