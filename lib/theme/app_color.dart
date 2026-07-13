import 'package:flutter/material.dart';

// ============================================================
//  MindCare – Design System  v3  (final)
//  Dark-mode: deep navy bg, violet + teal brand accents
//  Updated: motivational + resources screen tokens added
// ============================================================

class AppColors {
  AppColors._();

  // ── Backgrounds ────────────────────────────────────────────
  static const Color bgDark = Color(0xFF0A0E1A); // main scaffold
  static const Color bgCard = Color(0xFF111827); // card surface
  static const Color bgCardAlt = Color(0xFF0D1424); // nav / bottom bar
  static const Color bgInputFill = Color(0xFF1C2333); // text-field bg
  static const Color bgSurface = Color(
    0xFF162032,
  ); // raised surface / tooltip bg

  // ── Brand ──────────────────────────────────────────────────
  static const Color violet = Color(0xFF7C3AED);
  static const Color violetLight = Color(0xFFA855F7);
  static const Color teal = Color(0xFF00E5CC);
  static const Color tealDim = Color(0xFF00BFA5);

  // ── Feature Accents ────────────────────────────────────────
  static const Color accentBlue = Color(0xFF3B82F6); // AI Chatbot / Resources
  static const Color accentCyan = Color(0xFF06B6D4);
  static const Color accentPink = Color(0xFFEC4899); // Mood Tracker
  static const Color accentRed = Color(0xFFF43F5E);
  static const Color accentGreen = Color(0xFF10B981); // Wellness / saved
  static const Color accentMint = Color(0xFF00D68F);
  static const Color accentAmber = Color(0xFFFFB547); // Meditation / offline
  static const Color accentOrange = Color(0xFFF97316);
  static const Color accentEmergency = Color(
    0xFFFF4D8D,
  ); // Emergency / favourite

  // ── Mood ───────────────────────────────────────────────────
  static const Color moodVerySad = Color(0xFFEF4444);
  static const Color moodSad = Color(0xFFF97316);
  static const Color moodNeutral = Color(0xFFEAB308);
  static const Color moodHappy = Color(0xFF22C55E);
  static const Color moodVeryHappy = Color(0xFF7C3AED);

  // ── Wellness Activity Tags ──────────────────────────────────
  static const Color tagBreathing = Color(0xFF0EA5E9);
  static const Color tagMeditation = Color(0xFF8B5CF6);
  static const Color tagYoga = Color(0xFF10B981);
  static const Color tagRelax = Color(0xFFF59E0B);
  static const Color tagSleep = Color(0xFF6366F1);

  // ── Graph ──────────────────────────────────────────────────
  static const Color graphLine = Color(0xFF7C3AED);
  static const Color graphAvg = Color(0xFF22C55E);
  static const Color graphHighDot = Color(0xFFF97316);
  static const Color graphDotBorder = Color(0xFF7C3AED);

  // ── Motivational Quote card accents ────────────────────────
  // (gradientColors come from the model; these are fallbacks)
  static const Color quoteAccentA = Color(0xFF7C3AED);
  static const Color quoteAccentB = Color(0xFF06B6D4);

  // ── Resources ──────────────────────────────────────────────
  static const Color resourceStress = Color(0xFF7C3AED);
  static const Color resourceAnxiety = Color(0xFF3B82F6);
  static const Color resourceSelfCare = Color(0xFFEC4899);
  static const Color resourceMotivate = Color(0xFFFFB547);

  // ── Text ───────────────────────────────────────────────────
  static const Color textPrimary = Color(0xFFF0F4FF);
  static const Color textSecondary = Color(0xFF8B9CC8);
  static const Color textMuted = Color(0xFF4B5A7A);

  // ── Borders ────────────────────────────────────────────────
  static const Color borderSubtle = Color(0x1FFFFFFF); // rgba(255,255,255,0.12)
  static const Color borderViolet = Color(0x597C3AED);

  // ── Gradients ──────────────────────────────────────────────
  static const LinearGradient scaffoldGradient = LinearGradient(
    colors: [bgDark, Color(0xFF0C1220)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient progressGradient = LinearGradient(
    colors: [violet, teal],
  );

  /// Primary brand gradient — violet → teal (top-left to bottom-right)
  static const LinearGradient brandGradient = LinearGradient(
    colors: [violet, teal],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  /// Warm brand gradient — violet → pink (for motivational / quote cards)
  static const LinearGradient warmGradient = LinearGradient(
    colors: [Color(0xFF7C3AED), Color(0xFFEC4899)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // ── Glow helpers ───────────────────────────────────────────
  static Color glowViolet = const Color(0xFF7C3AED).withOpacity(0.28);
  static Color glowTeal = const Color(0xFF00E5CC).withOpacity(0.18);
  static Color glowPink = const Color(0xFFEC4899).withOpacity(0.20);
}

// ============================================================
//  Typography
// ============================================================

class AppText {
  AppText._();

  // pubspec.yaml → add:
  //   google_fonts: ^6.1.0
  //
  // Then swap the fontFamily strings:
  //   heading → GoogleFonts.plusJakartaSans(...)
  //   body    → GoogleFonts.dmSans(...)

  static const String fontHeading = 'PlusJakartaSans';
  static const String fontBody = 'DMSans';

  // ── Headings ───────────────────────────────────────────────
  static const TextStyle h1 = TextStyle(
    fontFamily: fontHeading,
    fontSize: 30,
    fontWeight: FontWeight.w800,
    letterSpacing: -1.0,
    height: 1.15,
    color: AppColors.textPrimary,
  );
  static const TextStyle h2 = TextStyle(
    fontFamily: fontHeading,
    fontSize: 20,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.5,
    color: AppColors.textPrimary,
  );
  static const TextStyle h3 = TextStyle(
    fontFamily: fontHeading,
    fontSize: 17,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.3,
    color: AppColors.textPrimary,
  );
  static const TextStyle h4 = TextStyle(
    fontFamily: fontHeading,
    fontSize: 15,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );

  // ── Body ───────────────────────────────────────────────────
  static const TextStyle body = TextStyle(
    fontFamily: fontBody,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    height: 1.5,
  );
  static const TextStyle bodyBold = TextStyle(
    fontFamily: fontBody,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  // ── Labels & captions ──────────────────────────────────────
  static const TextStyle caption = TextStyle(
    fontFamily: fontBody,
    fontSize: 11,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    height: 1.4,
  );
  static const TextStyle captionBold = TextStyle(
    fontFamily: fontBody,
    fontSize: 11,
    fontWeight: FontWeight.w600,
    color: AppColors.textSecondary,
  );
  static const TextStyle label = TextStyle(
    fontFamily: fontBody,
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  // ── Special ────────────────────────────────────────────────
  static const TextStyle statNumber = TextStyle(
    fontFamily: fontHeading,
    fontSize: 26,
    fontWeight: FontWeight.w800,
    height: 1.0,
  );
  static const TextStyle appBarTitle = TextStyle(
    fontFamily: fontHeading,
    fontSize: 20,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.5,
    color: AppColors.textPrimary,
  );
  static const TextStyle navLabel = TextStyle(
    fontFamily: fontBody,
    fontSize: 10,
    fontWeight: FontWeight.w600,
  );

  // ── Mood screen ────────────────────────────────────────────
  static const TextStyle moodLabel = TextStyle(
    fontFamily: fontBody,
    fontSize: 13,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );
  static const TextStyle chipLabel = TextStyle(
    fontFamily: fontBody,
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
  );

  // ── Wellness screen ────────────────────────────────────────
  static const TextStyle activityTitle = TextStyle(
    fontFamily: fontHeading,
    fontSize: 15,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );
  static const TextStyle activityDesc = TextStyle(
    fontFamily: fontBody,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    height: 1.4,
  );

  // ── Motivational / quote screen ────────────────────────────
  static const TextStyle quoteText = TextStyle(
    fontFamily: fontBody,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: Colors.white,
    height: 1.6,
    fontStyle: FontStyle.italic,
  );
  static const TextStyle quoteAuthor = TextStyle(
    fontFamily: fontBody,
    fontSize: 13,
    fontWeight: FontWeight.w600,
    color: Color(0xBFFFFFFF), // white 75%
  );

  // ── Resources / article screen ─────────────────────────────
  static const TextStyle articleHeading = TextStyle(
    fontFamily: fontHeading,
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );
  static const TextStyle articleBody = TextStyle(
    fontFamily: fontBody,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    height: 1.7,
  );
}
