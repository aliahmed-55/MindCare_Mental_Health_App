import 'package:flutter/material.dart';
import 'package:mindcare_chatbot/models/progress_item.dart';

class ProgressItem extends StatelessWidget {
  final ProgressItemData item;

  const ProgressItem({required this.item});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          item.value,
          style: TextStyle(
            color: item.color,
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          item.label,
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.black54, fontSize: 14),
        ),
      ],
    );
  }
}
