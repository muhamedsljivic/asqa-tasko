import 'package:task_management_app/constant/app_colors.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class MyButton extends StatelessWidget {
  // ignore: prefer_typing_uninitialized_variables
  var text, weight, textColor, btnBgColor, radius;
  double? textSize, height, elevation;
  VoidCallback? onPressed;
  bool? haveRoundedEdges, haveCustomElevation;

  MyButton({
    Key? key,
    this.text,
    this.textSize = 14,
    this.haveRoundedEdges = false,
    this.haveCustomElevation = false,
    this.textColor = kPrimaryColor,
    this.btnBgColor = kButtonColorLogin,
    this.height = 50,
    this.elevation = 0,
    this.radius = 10.0,
    this.weight = FontWeight.w600,
    this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            offset: Offset(0, 9),
            color: btnBgColor?.withOpacity(0.24) ??
                kSecondaryColor.withOpacity(0.24),
            blurRadius: 35,
            spreadRadius: 0,
          ),
        ],
        borderRadius: BorderRadius.circular(radius),
        color: btnBgColor ?? kSecondaryColor,
      ),
      child: MaterialButton(
        elevation: elevation,
        highlightElevation: elevation,
        onPressed: onPressed,
        color: btnBgColor,
        height: height,
        shape: haveRoundedEdges == true
            ? const StadiumBorder()
            : RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(radius),
              ),
        child: Text(
          '$text',
          style: TextStyle(
            fontSize: textSize,
            color: textColor,
            fontWeight: weight,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }
}
