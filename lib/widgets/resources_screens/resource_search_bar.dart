import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mindcare_chatbot/constants/app_colors.dart';

// ════════════════════════════════════════════════════════════
//  ResourcesSearchBar
// ════════════════════════════════════════════════════════════

class ResourcesSearchBar extends StatelessWidget {
  final ValueChanged<String> onChanged;
  const ResourcesSearchBar({super.key, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 4),
      child: TextField(
        onChanged: onChanged,
        style: const TextStyle(
          color: AppColors.textPrimary,
          fontFamily: AppText.fontBody,
          fontSize: 14,
        ),
        decoration: InputDecoration(
          hintText: 'Search articles...',
          hintStyle: const TextStyle(
            color: AppColors.textMuted,
            fontFamily: AppText.fontBody,
            fontSize: 14,
          ),
          prefixIcon: const Icon(
            Icons.search_rounded,
            color: AppColors.textMuted,
            size: 20,
          ),
          filled: true,
          fillColor: AppColors.bgInputFill,
          contentPadding: const EdgeInsets.symmetric(
            vertical: 0,
            horizontal: 16,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: const BorderSide(color: AppColors.borderSubtle),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: const BorderSide(color: AppColors.violet, width: 1.5),
          ),
        ),
      ),
    );
  }
}
