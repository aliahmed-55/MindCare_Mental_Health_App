import 'package:flutter/material.dart';
import 'package:mindcare_chatbot/constants/app_colors.dart';

class TagChip extends StatelessWidget {
  final String text;
  final Color bgColor;
  const TagChip({super.key, required this.text, required this.bgColor});

  @override
  Widget build(BuildContext context) => Container(
    height: 22,
    padding: const EdgeInsets.symmetric(horizontal: 10),
    decoration: BoxDecoration(
      color: bgColor.withOpacity(0.20),
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: bgColor.withOpacity(0.40)),
    ),
    child: Center(
      child: Text(
        text,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: bgColor,
        ),
      ),
    ),
  );
}
