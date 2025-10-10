import 'package:flutter/material.dart';

class ResultDialog extends StatelessWidget {
  final Map<String, dynamic> data;

  const ResultDialog({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("Submitted Data"),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: data.entries
            .map((entry) => Text("${entry.key}: ${entry.value}"))
            .toList(),
      ),
      actions: [
        TextButton(
          child: const Text("Close"),
          onPressed: () => Navigator.pop(context),
        )
      ],
    );
  }
}
