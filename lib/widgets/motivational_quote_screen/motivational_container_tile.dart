import 'package:flutter/material.dart';
import 'package:mindcare_chatbot/constants/app_colors.dart';

class MotivationalTile extends StatelessWidget {
  final String text;
  final Color backgroundColor;
  final Color textColor;

  const MotivationalTile({
    super.key,
    required this.text,
    this.backgroundColor = const Color(0x337C3AED),
    this.textColor = AppColors.violetLight,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: backgroundColor,
        border: Border.all(color: textColor.withOpacity(0.30)),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontFamily: AppText.fontBody,
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
      ),
    );
  }
}
