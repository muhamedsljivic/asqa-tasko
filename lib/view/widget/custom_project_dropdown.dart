import 'package:flutter/material.dart';
import 'package:task_management_app/constant/app_styling.dart';
import 'package:task_management_app/model/project_model/project_model.dart';

class AddProjectDropdownField extends StatelessWidget {
  final String labelText;
  final List<ProjectModel> items;
  final void Function(ProjectModel?) onChanged;

  AddProjectDropdownField({
    required this.labelText,
    required this.items,
    required this.onChanged,
    ProjectModel? selectedItem,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          labelText,
          style: const TextStyle(
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(
          height: 8,
        ),
        DropdownButtonFormField<ProjectModel>(
          items: items.map((project) {
            return DropdownMenuItem<ProjectModel>(
              value: project,
              child: Text(project.projectName),
            );
          }).toList(),
          onChanged: onChanged,
          decoration: InputDecoration(
            contentPadding: EdgeInsets.symmetric(vertical: 12, horizontal: 14),
            enabledBorder: TextFieldStyling.roundedBorder,
            focusedBorder: TextFieldStyling.roundedBorder,
          ),
        ),
      ],
    );
  }
}
