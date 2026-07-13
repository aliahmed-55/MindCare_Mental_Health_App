import 'package:flutter/material.dart';
import 'package:mindcare_chatbot/constants/app_colors.dart';
import 'package:mindcare_chatbot/models/motivational_card_model.dart';
import 'package:mindcare_chatbot/widgets/motivational_quote_screen/motivational_container_tile.dart';

import 'package:get/get.dart';

class MotivationalQuoteCard extends StatelessWidget {
  final MotivationalCardModel quote;
  final bool isDark;

  const MotivationalQuoteCard({
    super.key,
    required this.quote,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(0),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: quote.gradientColors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: quote.gradientColors.first.withOpacity(0.40),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Quote icon
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.25),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.format_quote_rounded,
                color: Colors.white,
                size: 20,
              ),
            ),
            const SizedBox(height: 16),

            // Quote title (the quote text)
            Text(
              quote.title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 17,
                fontStyle: FontStyle.italic,
                height: 1.6,
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(height: 14),

            // Author
            Row(
              children: [
                Container(
                  width: 3,
                  height: 16,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(2),
                    color: Colors.white.withOpacity(0.70),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    quote.description,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.85),
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Tag chip
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.20),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                quote.tag,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
