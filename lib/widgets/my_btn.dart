import 'package:flutter/material.dart';

class MyBtn extends StatelessWidget {
  final void Function()? onPressed;
  final ButtonStyle? btnStyle;
  final String text;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      child: Text(
        text,
        style: textStyle ?? TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
      onPressed: onPressed,
      style: btnStyle ?? ElevatedButton.styleFrom(
        backgroundColor: Colors.deepPurple,
        fixedSize: Size(double.maxFinite, 50),
        // fixedSize: Size(300, 50),
      ),
    );
  }

  MyBtn({this.onPressed, this.btnStyle, required this.text, this.textStyle});
}
