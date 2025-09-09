import 'package:flutter/material.dart';

class StartScreen extends StatelessWidget {
  const StartScreen(this.startQuiz, {super.key});
  final void Function() startQuiz;

  @override
  Widget build(context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            'assets/images/quiz.png',
            width: 300,
            color: Color(0xFF7FA99B),
          ),
          SizedBox(height: 30),
          const Text(
            "Let's learn flutter",
            style: TextStyle(
              color: Color(0xFF394A51),
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 30),
          OutlinedButton.icon(
            onPressed: () {
              startQuiz();
            },
            style: OutlinedButton.styleFrom(
              foregroundColor: Color(0xFF394A51),
              side: BorderSide(color: const Color.fromARGB(143, 82, 82, 82)),
            ),
            icon: Icon(Icons.arrow_right),
            label: Text('Start'),
          ),
        ],
      ),
    );
  }
}
