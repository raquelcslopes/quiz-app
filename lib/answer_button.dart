import 'package:flutter/material.dart';

class AnswerButton extends StatelessWidget {
  AnswerButton(this.text, this.buttonFunction, {super.key});

  final String text;
  final void Function() buttonFunction;

  @override
  Widget build(context) {
    return ElevatedButton(
      onPressed: buttonFunction,
      child: Text(text, textAlign: TextAlign.center),
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.symmetric(vertical: 10, horizontal: 30),
        foregroundColor: Color(0xFF394A51),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(80),
        ),
      ),
    );
  }
}
