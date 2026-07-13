import 'package:flutter/material.dart';

class Onboarding3Categories extends StatelessWidget {
  final IconData icon;
  final String categoriesname;
  final Color accentColor;
  final Color bgcolor;

  const Onboarding3Categories({
    super.key,
    required this.categoriesname,
    required this.icon,
    this.accentColor = _teal,
    this.bgcolor = const Color(0xFF111827),
  });

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: _bgCard,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: accentColor.withOpacity(0.30)),
      boxShadow: [
        BoxShadow(
          color: accentColor.withOpacity(0.08),
          blurRadius: 14,
          offset: const Offset(0, 5),
        ),
      ],
    ),
    child: Row(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: accentColor.withOpacity(0.14),
            borderRadius: BorderRadius.circular(13),
            border: Border.all(color: accentColor.withOpacity(0.30)),
          ),
          child: Icon(icon, color: accentColor, size: 24),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Text(
            categoriesname,
            style: const TextStyle(
              color: _txtP,
              fontSize: 15,
              fontWeight: FontWeight.w600,
              height: 1.4,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        const SizedBox(width: 8),
        Icon(
          Icons.arrow_forward_ios_rounded,
          color: accentColor.withOpacity(0.50),
          size: 14,
        ),
      ],
    ),
  );
}

// ── Palette (always dark) ─────────────────────────────────────
const _bg = Color(0xFF0A0E1A);
const _bgCard = Color(0xFF111827);
const _bgEl = Color(0xFF1A2236);
const _teal = Color(0xFF00E5CC);
const _violet = Color(0xFF7C3AED);
const _rose = Color(0xFFFF4D8D);
const _amber = Color(0xFFFFB547);
const _green = Color(0xFF00D68F);
const _blue = Color(0xFF3B82F6);
const _txtP = Color(0xFFF0F4FF);
const _txtS = Color(0xFF8B9CC8);
const _glass = Color(0x22FFFFFF);

// ════════════════════════════════════════════════════════════
//  SHARED PRIVATE WIDGETS
// ════════════════════════════════════════════════════════════

// ── Per-page ambient orbs ─────────────────────────────────────
class _OnboardingOrbs extends StatelessWidget {
  final int page;
  const _OnboardingOrbs({required this.page});

  static const _configs = [
    [_violet, _teal],
    [_teal, _blue],
    [_violet, _rose],
    [_rose, _violet],
  ];

  @override
  Widget build(BuildContext context) {
    final colors = _configs[page % _configs.length];
    return Stack(
      children: [
        Positioned(
          top: -70,
          left: -50,
          child: Container(
            width: 240,
            height: 240,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [colors[0].withOpacity(0.20), Colors.transparent],
              ),
            ),
          ),
        ),
        Positioned(
          bottom: -60,
          right: -50,
          child: Container(
            width: 210,
            height: 210,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [colors[1].withOpacity(0.16), Colors.transparent],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ── Large logo (Screen 1) ─────────────────────────────────────
class _OnboardingLogo extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Container(
    width: 110,
    height: 110,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      gradient: LinearGradient(
        colors: [_violet.withOpacity(0.22), _teal.withOpacity(0.12)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      border: Border.all(color: Colors.white.withOpacity(0.12), width: 1.5),
      boxShadow: [
        BoxShadow(
          color: _violet.withOpacity(0.30),
          blurRadius: 30,
          offset: const Offset(0, 10),
        ),
        BoxShadow(
          color: _teal.withOpacity(0.15),
          blurRadius: 20,
          spreadRadius: 5,
        ),
      ],
    ),
    child: Padding(
      padding: const EdgeInsets.all(20),
      child: Image.asset(
        'assets/images/MindCare logo.png',
        fit: BoxFit.contain,
      ),
    ),
  );
}

// ── Icon illustration badge (Screens 2 & 4) ──────────────────
class _IllustrationBadge extends StatelessWidget {
  final IconData icon;
  final Color color;
  final double size;
  const _IllustrationBadge({
    required this.icon,
    required this.color,
    required this.size,
  });

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      gradient: RadialGradient(
        colors: [color.withOpacity(0.22), color.withOpacity(0.04)],
      ),
      border: Border.all(color: color.withOpacity(0.30), width: 1.5),
      boxShadow: [
        BoxShadow(
          color: color.withOpacity(0.25),
          blurRadius: 28,
          offset: const Offset(0, 8),
        ),
      ],
    ),
    child: Icon(icon, color: color, size: size * 0.42),
  );
}

// ── Animated progress dots ────────────────────────────────────
class _OnboardingDots extends StatelessWidget {
  final int current;
  final int total;
  const _OnboardingDots({required this.current, this.total = 4});

  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: List.generate(total, (i) {
      final isActive = i == current;
      return AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.symmetric(horizontal: 4),
        width: isActive ? 24 : 8,
        height: 8,
        decoration: BoxDecoration(
          color: isActive ? _teal : _bgEl,
          borderRadius: BorderRadius.circular(4),
          boxShadow: isActive
              ? [BoxShadow(color: _teal.withOpacity(0.40), blurRadius: 8)]
              : [],
        ),
      );
    }),
  );
}

// ── Feature data model ────────────────────────────────────────
class _FeatureData {
  final IconData icon;
  final String labelKey;
  final Color color;
  const _FeatureData({
    required this.icon,
    required this.labelKey,
    required this.color,
  });
}
