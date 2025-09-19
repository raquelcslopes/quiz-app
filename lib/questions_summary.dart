import 'package:first_app/summary_item.dart';
import 'package:flutter/material.dart';

class QuestionsSummary extends StatelessWidget {
  const QuestionsSummary(
    this.summaryData, {
    super.key,
    // required this.onRestart,
  });

  final List<Map<String, Object>> summaryData;
  //final void Function() onRestart;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 650,
          child: Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: summaryData.map((data) {
                  return Container(
                    padding: EdgeInsets.only(bottom: 20),
                    child: SummaryItem(itemData: data),
                  );
                }).toList(),
              ),
            ),
          ),
        ),
        SizedBox(height: 40),
        ElevatedButton(
          onPressed: onRestart,
          style: ElevatedButton.styleFrom(foregroundColor: Color(0xFF394A51)),
          child: Text(
            'Restart Quiz',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}
