import 'package:flutter/material.dart';
import 'package:task_management_app/constant/app_colors.dart';
import 'package:task_management_app/view/widget/my_text.dart';

class AddProjectDropdownField extends StatelessWidget {
  final String labelText;
  final List<String> items;
  final ValueChanged<String?>? onChanged;

  AddProjectDropdownField({
    required this.labelText,
    required this.items,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MyText(
          text: labelText,
          weight: FontWeight.w500,
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          items: items.map((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: MyText(text: value),
            );
          }).toList(),
          onChanged: onChanged,
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 10,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(
                color: kBorderColor,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(
                color: kSecondaryColor,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
