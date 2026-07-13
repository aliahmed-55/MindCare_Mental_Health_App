import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:mindcare_chatbot/models/motivational_card_model.dart';

const _bgCard = Color(0xFF111827);

const _violet = Color(0xFF7C3AED);

const _txtPDark = Color(0xFFF0F4FF);

const _borderDark = Color(0x1FFFFFFF);

// ── Light palette constants ───────────────────────────────────

const _bgCardLight = Color(0xFFFFFFFF);

const _txtPLight = Color(0xFF1E1B4B);

const _borderLight = Color(0xFFDDD6FE);

// ── Theme helpers ─────────────────────────────────────────────
Color _tp(bool d) => d ? _txtPDark : _txtPLight;

Color _bc(bool d) => d ? _bgCard : _bgCardLight;
Color _bd(bool d) => d ? _borderDark : _borderLight.withOpacity(0.6);

// ════════════════════════════════════════════════════════════
//  RecentQuoteCard
// ════════════════════════════════════════════════════════════

class RecentQuoteCard extends StatelessWidget {
  final MotivationalCardModel quote;
  final bool isDark;

  const RecentQuoteCard({super.key, required this.quote, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _bc(isDark),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _bd(isDark)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: quote.gradientColors,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.format_quote_rounded,
              color: Colors.white,
              size: 18,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  quote.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: _tp(isDark),
                    fontSize: 13,
                    fontStyle: FontStyle.italic,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  quote.description,
                  style: TextStyle(
                    color: _violet,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
