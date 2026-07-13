// ================================================================
// lib/theme/app_colors.dart
// MindCare — Complete Design System (v4)
// Dark-mode: deep navy bg, violet + teal brand accents
// Auth / Onboarding / Splash tokens added
// ================================================================

import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // ── Core Backgrounds ─────────────────────────────────────────
  static const Color bgDark = Color(0xFF0A0E1A); // main scaffold
  static const Color bgCard = Color(0xFF111827); // card surfaces
  static const Color bgCardAlt = Color(0xFF0D1424); // nav / bottom bar
  static const Color bgInputFill = Color(0xFF1C2333); // text-field fill
  static const Color bgSurface = Color(0xFF162032); // raised surface
  static const Color bgElevated = Color(0xFF1A2236); // slightly raised
  static const Color bgOverlay = Color(0xFF232F47); // modal overlays

  // ── Brand / Primary ──────────────────────────────────────────
  static const Color violet = Color(0xFF7C3AED);
  static const Color violetLight = Color(0xFFA855F7);
  static const Color violetDeep = Color(0xFF5B21B6);
  static const Color teal = Color(0xFF00E5CC);
  static const Color tealDim = Color(0xFF00BFA5);

  // ── Auth / Splash / Onboarding Specific ──────────────────────
  // Card gradient (replaces the original blue-pink gradient)
  static const Color authCardStart = Color(0xFF1A1040); // deep violet-dark
  static const Color authCardEnd = Color(0xFF0E1A2E); // deep navy

  // Glass card border
  static const Color authBorder = Color(0x44FFFFFF);

  // Input fields inside auth cards
  static const Color authInputFill = Color(0xFF1E2A40);
  static const Color authInputBorder = Color(0x33FFFFFF);
  static const Color authInputFocus = teal;

  // Auth button — gradient
  static const Color authBtnStart = violet;
  static const Color authBtnEnd = teal;

  // Auth text link color
  static const Color authLink = teal;

  // Splash background gradient
  static const Color splashStart = Color(0xFF0A0E1A);
  static const Color splashMid = Color(0xFF130B2A);
  static const Color splashEnd = Color(0xFF071423);

  // Splash logo glow
  static const Color splashGlow = Color(0x447C3AED);

  // Onboarding background
  static const Color onboardingBg1 = Color(0xFF0A0E1A);
  static const Color onboardingBg2 = Color(0xFF0F1424);

  // Onboarding card/tile
  static const Color onboardingCard = Color(0xFF111827);
  static const Color onboardingBorder = Color(0x22FFFFFF);

  // Onboarding feature icon colors
  static const Color onboardingIcon1 = teal; // AI Chatbot
  static const Color onboardingIcon2 = violet; // Mood tracking
  static const Color onboardingIcon3 = Color(0xFF00D68F); // Wellness

  // Onboarding progress dots
  static const Color dotActive = teal;
  static const Color dotInactive = Color(0xFF2D3748);

  // Guest button border
  static const Color guestBorder = Color(0x66FFFFFF);

  // ── Feature Accents ──────────────────────────────────────────
  static const Color accentBlue = Color(0xFF3B82F6);
  static const Color accentCyan = Color(0xFF06B6D4);
  static const Color accentPink = Color(0xFFEC4899);
  static const Color accentRed = Color(0xFFF43F5E);
  static const Color accentGreen = Color(0xFF10B981);
  static const Color accentMint = Color(0xFF00D68F);
  static const Color accentAmber = Color(0xFFFFB547);
  static const Color accentOrange = Color(0xFFF97316);
  static const Color accentEmergency = Color(0xFFFF4D8D);
  static const Color accentRose = Color(0xFFFF4D8D);

  // ── Mood ─────────────────────────────────────────────────────
  static const Color moodVerySad = Color(0xFFEF4444);
  static const Color moodSad = Color(0xFFF97316);
  static const Color moodNeutral = Color(0xFFEAB308);
  static const Color moodHappy = Color(0xFF22C55E);
  static const Color moodVeryHappy = Color(0xFF7C3AED);

  // ── Wellness Activity Tags ────────────────────────────────────
  static const Color tagBreathing = Color(0xFF0EA5E9);
  static const Color tagMeditation = Color(0xFF8B5CF6);
  static const Color tagYoga = Color(0xFF10B981);
  static const Color tagRelax = Color(0xFFF59E0B);
  static const Color tagSleep = Color(0xFF6366F1);

  // ── Graph ────────────────────────────────────────────────────
  static const Color graphLine = Color(0xFF7C3AED);
  static const Color graphAvg = Color(0xFF22C55E);
  static const Color graphHighDot = Color(0xFFF97316);
  static const Color graphDotBorder = Color(0xFF7C3AED);

  // ── Motivational ─────────────────────────────────────────────
  static const Color quoteAccentA = Color(0xFF7C3AED);
  static const Color quoteAccentB = Color(0xFF06B6D4);

  // ── Resources ────────────────────────────────────────────────
  static const Color resourceStress = Color(0xFF7C3AED);
  static const Color resourceAnxiety = Color(0xFF3B82F6);
  static const Color resourceSelfCare = Color(0xFFEC4899);
  static const Color resourceMotivate = Color(0xFFFFB547);

  // ── Text ─────────────────────────────────────────────────────
  static const Color textPrimary = Color(0xFFF0F4FF);
  static const Color textSecondary = Color(0xFF8B9CC8);
  static const Color textMuted = Color(0xFF4B5A7A);

  // ── Borders ──────────────────────────────────────────────────
  static const Color borderSubtle = Color(0x1FFFFFFF);
  static const Color borderGlass = Color(0x22FFFFFF);
  static const Color borderViolet = Color(0x597C3AED);

  // ── Gradients ────────────────────────────────────────────────
  static const LinearGradient scaffoldGradient = LinearGradient(
    colors: [bgDark, Color(0xFF0C1220)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
  static const LinearGradient progressGradient = LinearGradient(
    colors: [violet, teal],
  );
  static const LinearGradient brandGradient = LinearGradient(
    colors: [violet, teal],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  static const LinearGradient warmGradient = LinearGradient(
    colors: [Color(0xFF7C3AED), Color(0xFFEC4899)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Auth card gradient (dark glass effect)
  static const LinearGradient authCardGradient = LinearGradient(
    colors: [Color(0xFF1A1040), Color(0xFF0E1A2E)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Splash screen gradient
  static const LinearGradient splashGradient = LinearGradient(
    colors: [splashStart, splashMid, splashEnd],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Onboarding background gradient
  static const LinearGradient onboardingGradient = LinearGradient(
    colors: [onboardingBg1, onboardingBg2],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // ── Glow helpers ─────────────────────────────────────────────
  static Color glowViolet = const Color(0xFF7C3AED).withOpacity(0.28);
  static Color glowTeal = const Color(0xFF00E5CC).withOpacity(0.18);
  static Color glowPink = const Color(0xFFEC4899).withOpacity(0.20);
  static Color glowSplash = const Color(0xFF7C3AED).withOpacity(0.35);
}

// ================================================================
// Typography — Plus Jakarta Sans (headings) + DM Sans (body)
// pubspec.yaml: google_fonts: ^6.1.0
// ================================================================

class AppText {
  AppText._();

  static const String fontHeading = 'PlusJakartaSans';
  static const String fontBody = 'DMSans';

  // ── Headings ─────────────────────────────────────────────────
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

  // ── Auth Specific ─────────────────────────────────────────────
  // App name on auth screens
  static const TextStyle authAppName = TextStyle(
    fontFamily: fontHeading,
    fontSize: 36,
    fontWeight: FontWeight.w800,
    letterSpacing: -1.2,
    color: AppColors.textPrimary,
  );
  // Headline on auth cards ("Welcome Back!" / "Create account")
  static const TextStyle authHeadline = TextStyle(
    fontFamily: fontHeading,
    fontSize: 24,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.5,
    color: AppColors.textPrimary,
  );
  // Sub-text on auth cards
  static const TextStyle authSubtext = TextStyle(
    fontFamily: fontBody,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    height: 1.5,
  );
  // Input label on auth screens
  static const TextStyle authInputLabel = TextStyle(
    fontFamily: fontBody,
    fontSize: 13,
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
  );
  // Auth button text
  static const TextStyle authButton = TextStyle(
    fontFamily: fontHeading,
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: Colors.white,
    letterSpacing: 0.2,
  );
  // Auth link text ("Forgot Password?", "Sign UP")
  static const TextStyle authLink = TextStyle(
    fontFamily: fontBody,
    fontSize: 15,
    fontWeight: FontWeight.w600,
    color: AppColors.teal,
  );
  // OR divider text
  static const TextStyle authOr = TextStyle(
    fontFamily: fontHeading,
    fontSize: 13,
    fontWeight: FontWeight.w700,
    color: AppColors.textSecondary,
    letterSpacing: 2,
  );

  // ── Splash Specific ───────────────────────────────────────────
  static const TextStyle splashTitle = TextStyle(
    fontFamily: fontHeading,
    fontSize: 38,
    fontWeight: FontWeight.w800,
    letterSpacing: -1.0,
    color: AppColors.textPrimary,
  );
  static const TextStyle splashTagline = TextStyle(
    fontFamily: fontBody,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    height: 1.5,
  );

  // ── Onboarding Specific ───────────────────────────────────────
  static const TextStyle onboardingTitle = TextStyle(
    fontFamily: fontHeading,
    fontSize: 28,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.8,
    color: AppColors.textPrimary,
    height: 1.2,
  );
  static const TextStyle onboardingSubtitle = TextStyle(
    fontFamily: fontBody,
    fontSize: 15,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    height: 1.6,
  );
  static const TextStyle onboardingFeature = TextStyle(
    fontFamily: fontBody,
    fontSize: 15,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
    height: 1.4,
  );
  static const TextStyle onboardingBadge = TextStyle(
    fontFamily: fontHeading,
    fontSize: 10,
    fontWeight: FontWeight.w700,
    color: AppColors.teal,
    letterSpacing: 1,
  );

  // ── Body ─────────────────────────────────────────────────────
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

  // ── Labels & captions ────────────────────────────────────────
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

  // ── Special ──────────────────────────────────────────────────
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
    color: Color(0xBFFFFFFF),
  );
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
