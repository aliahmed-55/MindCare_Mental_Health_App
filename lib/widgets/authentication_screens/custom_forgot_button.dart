import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CcustomForgotButton extends StatelessWidget {
  final VoidCallback ontap;
  final Color bgColor;
  final String name;
  final TextEditingController emailcontroller;
  final bool isLoading;

  const CcustomForgotButton({
    super.key,
    required this.ontap,
    required this.bgColor,
    required this.name,
    required this.emailcontroller,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) => Column(
    children: [
      _AuthTextField(
        controller: emailcontroller,
        label: 'email'.tr,
        icon: Icons.email_outlined,
      ),
      const SizedBox(height: 20),
      GestureDetector(
        onTap: isLoading ? null : ontap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 52,
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: isLoading
                ? const LinearGradient(
                    colors: [Color(0xFF2D3748), Color(0xFF374151)],
                  )
                : const LinearGradient(
                    colors: [_teal, Color(0xFF00BFA5)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
            borderRadius: BorderRadius.circular(14),
            boxShadow: isLoading
                ? []
                : [
                    BoxShadow(
                      color: _teal.withOpacity(0.38),
                      blurRadius: 14,
                      offset: const Offset(0, 6),
                    ),
                  ],
          ),
          child: Center(
            child: isLoading
                ? const SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2.5,
                    ),
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.send_rounded,
                        color: Colors.white,
                        size: 18,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    ],
  );
}

class BackTologin extends StatelessWidget {
  final VoidCallback ontap;
  final Color bgColor;
  final String name;
  const BackTologin({
    super.key,
    required this.ontap,
    required this.bgColor,
    required this.name,
  });

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: ontap,
    child: Container(
      height: 50,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withOpacity(0.18)),
      ),
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.arrow_back_ios_rounded, color: _txtS, size: 14),
            const SizedBox(width: 6),
            Text(
              name,
              style: const TextStyle(
                color: _txtS,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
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
const _txtP = Color(0xFFF0F4FF);
const _txtS = Color(0xFF8B9CC8);
const _glass = Color(0x22FFFFFF);

// ════════════════════════════════════════════════════════════
//  SHARED PRIVATE WIDGETS
// ════════════════════════════════════════════════════════════

// ── Ambient glow orbs ────────────────────────────────────────
class _AmbientOrbs extends StatelessWidget {
  final Color topColor;
  final Color bottomColor;
  const _AmbientOrbs({required this.topColor, required this.bottomColor});

  @override
  Widget build(BuildContext context) => Stack(
    children: [
      Positioned(
        top: -70,
        right: -50,
        child: Container(
          width: 230,
          height: 230,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [topColor.withOpacity(0.20), Colors.transparent],
            ),
          ),
        ),
      ),
      Positioned(
        bottom: -60,
        left: -50,
        child: Container(
          width: 210,
          height: 210,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [bottomColor.withOpacity(0.18), Colors.transparent],
            ),
          ),
        ),
      ),
      Positioned(
        top: MediaQuery.of(context).size.height * 0.4,
        left: -30,
        child: Container(
          width: 130,
          height: 130,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [_teal.withOpacity(0.08), Colors.transparent],
            ),
          ),
        ),
      ),
    ],
  );
}

// ── App logo + gradient name ──────────────────────────────────
class _AppBranding extends StatelessWidget {
  const _AppBranding();

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Container(
        width: 68,
        height: 68,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            colors: [_violet.withOpacity(0.22), _teal.withOpacity(0.10)],
          ),
          border: Border.all(color: Colors.white.withOpacity(0.12), width: 1.5),
          boxShadow: [
            BoxShadow(
              color: _violet.withOpacity(0.30),
              blurRadius: 22,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(13),
          child: Image.asset(
            'assets/images/MindCare logo.png',
            fit: BoxFit.contain,
          ),
        ),
      ),
      const SizedBox(height: 12),
      ShaderMask(
        shaderCallback: (b) => const LinearGradient(
          colors: [_violet, _teal],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ).createShader(b),
        child: const Text(
          'MindCare',
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.w800,
            letterSpacing: -1.0,
            color: Colors.white,
          ),
        ),
      ),
    ],
  );
}

// ── Dark text field ───────────────────────────────────────────
Widget _darkField({
  required TextEditingController controller,
  required String label,
  required IconData icon,
  bool obscure = false,
}) => TextField(
  controller: controller,
  obscureText: obscure,
  style: const TextStyle(color: _txtP, fontSize: 14),
  decoration: InputDecoration(
    labelText: label,
    labelStyle: const TextStyle(color: _txtS, fontSize: 13),
    suffixIcon: Icon(icon, color: _txtS, size: 20),
    filled: true,
    fillColor: _bgEl,
    contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: const BorderSide(color: _glass),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: const BorderSide(color: _glass),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: const BorderSide(color: _teal, width: 1.8),
    ),
  ),
);

// ── Gradient primary button ───────────────────────────────────
Widget _gradientButton({
  required String text,
  required VoidCallback? onTap,
  bool isLoading = false,
}) => GestureDetector(
  onTap: onTap,
  child: Container(
    height: 52,
    width: double.infinity,
    decoration: BoxDecoration(
      gradient: onTap == null
          ? const LinearGradient(colors: [Color(0xFF2D3748), Color(0xFF374151)])
          : const LinearGradient(
              colors: [_violet, Color(0xFF5B21B6)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
      borderRadius: BorderRadius.circular(14),
      boxShadow: onTap == null
          ? []
          : [
              BoxShadow(
                color: _violet.withOpacity(0.40),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
    ),
    child: Center(
      child: isLoading
          ? const SizedBox(
              width: 22,
              height: 22,
              child: CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 2.5,
              ),
            )
          : Text(
              text,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
            ),
    ),
  ),
);

// ── Dark text field (class version for Signup & Forgot) ───────
class _AuthTextField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final IconData icon;
  final bool obscure;

  const _AuthTextField({
    required this.label,
    required this.controller,
    required this.icon,
    this.obscure = false,
  });

  @override
  Widget build(BuildContext context) => TextField(
    controller: controller,
    obscureText: obscure,
    style: const TextStyle(color: _txtP, fontSize: 14),
    decoration: InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: _txtS, fontSize: 13),
      suffixIcon: Icon(icon, color: _txtS, size: 20),
      filled: true,
      fillColor: _bgEl,
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: _glass),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: _glass),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: _teal, width: 1.8),
      ),
    ),
  );
}

// ── Divider row with centred label ────────────────────────────
Widget _dividerRow(String label) => Row(
  children: [
    Expanded(
      child: Container(height: 1, color: Colors.white.withOpacity(0.08)),
    ),
    Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Text(
        label,
        style: TextStyle(color: _txtS.withOpacity(0.8), fontSize: 12),
      ),
    ),
    Expanded(
      child: Container(height: 1, color: Colors.white.withOpacity(0.08)),
    ),
  ],
);

// ── OR divider ────────────────────────────────────────────────
Widget _orDivider() => Row(
  children: [
    Expanded(
      child: Container(height: 1, color: Colors.white.withOpacity(0.08)),
    ),
    const Padding(
      padding: EdgeInsets.symmetric(horizontal: 12),
      child: Text(
        'OR',
        style: TextStyle(
          color: _txtS,
          fontSize: 11,
          fontWeight: FontWeight.w700,
          letterSpacing: 2,
        ),
      ),
    ),
    Expanded(
      child: Container(height: 1, color: Colors.white.withOpacity(0.08)),
    ),
  ],
);
