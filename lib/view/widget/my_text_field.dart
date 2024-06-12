import 'package:task_management_app/constant/app_colors.dart';
import 'package:task_management_app/constant/app_styling.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class MyTextField extends StatefulWidget {
  var labelText, hintText;
  bool? obSecure;
  double? bottomPadding;
  TextEditingController? controller = TextEditingController();
  Widget? suffixIcon;

  MyTextField({
    Key? key,
    this.labelText,
    this.hintText,
    this.bottomPadding = 25.0,
    this.controller,
    this.obSecure = false,
    this.suffixIcon,
  }) : super(key: key);

  @override
  _MyTextFieldState createState() => _MyTextFieldState();
}

class _MyTextFieldState extends State<MyTextField> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: widget.bottomPadding!,
      ),
      child: TextFormField(
        controller: widget.controller,
        style: TextFieldStyling.textStyle,
        obscureText: widget.obSecure!,
        obscuringCharacter: "*",
        textAlignVertical: TextAlignVertical.center,
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(
            horizontal: 15,
            vertical: 12,
          ),
          prefixIcon: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '${widget.labelText} : ',
                style: TextFieldStyling.labelStyle,
              ),
            ],
          ),
          suffixIcon: widget.suffixIcon, // Add the suffix icon here
          hintText: '${widget.hintText}',
          hintStyle: TextFieldStyling.hintStyle,
          enabledBorder: TextFieldStyling.enableBorder,
          focusedBorder: TextFieldStyling.focusBorder,
        ),
      ),
    );
  }
}

// ignore: must_be_immutable
class CustomTextField extends StatefulWidget {
  var labelText, hintText;
  bool? obSecure, haveSuffixIcon;
  TextEditingController? controller = TextEditingController();

  CustomTextField({
    Key? key,
    this.labelText,
    this.hintText,
    this.controller,
    this.obSecure = false,
    this.haveSuffixIcon = false,
  }) : super(key: key);

  @override
  _CustomTextFieldState createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 20,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            '${widget.labelText}',
            style: TextFieldStyling.labelStyle2,
          ),
          const SizedBox(
            height: 2,
          ),
          TextFormField(
            controller: widget.controller,
            style: TextFieldStyling.textStyle2,
            obscureText: widget.obSecure!,
            obscuringCharacter: "*",
            textAlignVertical: TextAlignVertical.center,
            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(
                horizontal: 15,
                vertical: 12,
              ),
              suffixIcon: widget.haveSuffixIcon == true
                  ? GestureDetector(
                      onTap: () {
                        setState(() {
                          widget.obSecure = !widget.obSecure!;
                        });
                      },
                      child: Icon(
                        widget.obSecure!
                            ? Icons.visibility_off
                            : Icons.visibility,
                        color: kPurpleColor,
                      ),
                    )
                  : const SizedBox(
                      width: 1,
                      height: 1,
                    ),
              hintText: '${widget.hintText}',
              hintStyle: TextFieldStyling.hintStyle2,
              enabledBorder: TextFieldStyling.roundedBorder,
              focusedBorder: TextFieldStyling.roundedBorder,
            ),
          ),
        ],
      ),
    );
  }
}
