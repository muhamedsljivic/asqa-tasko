import 'package:get/get_navigation/get_navigation.dart';
import 'package:task_management_app/controller/company_controller/task_controller/task_controller.dart';
import 'package:task_management_app/constant/app_colors.dart';
import 'package:task_management_app/constant/app_styling.dart';
import 'package:task_management_app/view/widget/my_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Tasks extends StatelessWidget {
  const Tasks({Key? key}) : super(key: key);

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
                          await showDialog<void>(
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
                                          // key: _formKey,
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: <Widget>[
                                              Padding(
                                                padding:
                                                    const EdgeInsets.all(8),
                                                child: TextFormField(),
                                              ),
                                              Padding(
                                                padding:
                                                    const EdgeInsets.all(8),
                                                child: TextFormField(),
                                              ),
                                              Padding(
                                                padding:
                                                    const EdgeInsets.all(8),
                                                child: ElevatedButton(
                                                  child: const Text('Submit'),
                                                  onPressed: () {
                                                    // if (_formKey.currentState!.validate()) {
                                                    //   _formKey.currentState!.save();
                                                    // }
                                                  },
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ));
                        },
                        child: Text("Add new task")),
                  ],
                ),
              ),
            ),
            SliverPadding(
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
            ),
          ],
        );
      },
    );
  }

  Widget tasksTiles(String taskName, bool isSelected, int index) {
    return GetBuilder<TaskController>(
      init: TaskController(),
      builder: (controller) {
        return Container(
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
        );
      },
    );
  }
}
