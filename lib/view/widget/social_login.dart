import 'package:flutter/material.dart';
import 'package:task_management_app/constant/app_colors.dart';

class SocialLogin extends StatelessWidget {
  const SocialLogin({
    super.key,
    required this.icon,
    required this.onTap,
  });

  final String icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 51.48,
        decoration: BoxDecoration(
          color: kPrimaryColor,
          borderRadius: BorderRadius.circular(9.19),
          border: Border.all(
            width: 0.92,
            color: kBorderColor,
          ),
        ),
        child: Center(
          child: Image.asset(
            icon,
            height: 24,
          ),
        ),
      ),
    );
  }
}