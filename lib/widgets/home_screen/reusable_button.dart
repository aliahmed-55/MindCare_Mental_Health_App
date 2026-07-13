import 'package:flutter/material.dart';
import 'package:mindcare_chatbot/constants/app_colors.dart';

class ReusableButton extends StatelessWidget {
  final String text;
  final Color bgColor;
  final VoidCallback onTap;

  const ReusableButton({
    super.key,
    required this.text,
    required this.bgColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontFamily: AppText.fontBody,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
