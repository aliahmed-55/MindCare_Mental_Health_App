import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mindcare_chatbot/viewmodels/forgot_controller.dart';
import 'package:mindcare_chatbot/views/login_screens/login_screen.dart';
import 'package:mindcare_chatbot/widgets/authentication_screens/custom_forgot_button.dart';

// ================================================================
// FORGOT PASSWORD SCREEN
// lib/views/login_screens/forgot_screen.dart
// ================================================================

// ─── Palette ──────────────────────────────────────────────────
const _bg = Color(0xFF0A0E1A);
const _bgEl = Color(0xFF1A2236);
const _teal = Color(0xFF00E5CC);
const _violet = Color(0xFF7C3AED);
const _rose = Color(0xFFFF4D8D);
const _txtP = Color(0xFFF0F4FF);
const _txtS = Color(0xFF8B9CC8);
const _glass = Color(0x22FFFFFF);

class ForgotScreen extends StatelessWidget {
  const ForgotScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ForgetController controller = Get.put(ForgetController());

    return Scaffold(
      backgroundColor: _bg,
      body: Stack(
        children: [
          _AmbientOrbs(topColor: _teal, bottomColor: _violet),

          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final width = constraints.maxWidth;
                final height = constraints.maxHeight;
                final cardW = width < 600 ? width * 0.92 : 420.0;

                return Center(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(vertical: 24),
                    child: Column(
                      children: [
                        // ── Branding ─────────────────────────────────
                        _AppBranding(),
                        const SizedBox(height: 28),

                        // ── Auth card ─────────────────────────────────
                        Container(
                          width: cardW,
                          padding: EdgeInsets.symmetric(
                            horizontal: cardW * 0.08,
                            vertical: 32,
                          ),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                const Color(0xFF1A1040).withOpacity(0.95),
                                const Color(0xFF0E1A2E).withOpacity(0.95),
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(28),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.12),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: _teal.withOpacity(0.12),
                                blurRadius: 40,
                                offset: const Offset(0, 16),
                              ),
                            ],
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // Lock icon badge
                              Container(
                                width: 64,
                                height: 64,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: LinearGradient(
                                    colors: [
                                      _violet.withOpacity(0.2),
                                      _teal.withOpacity(0.1),
                                    ],
                                  ),
                                  border: Border.all(
                                    color: _teal.withOpacity(0.3),
                                  ),
                                ),
                                child: const Icon(
                                  Icons.lock_reset_rounded,
                                  color: _teal,
                                  size: 30,
                                ),
                              ),
                              const SizedBox(height: 18),

                              const Text(
                                'Reset Password 🔑',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: _txtP,
                                  fontSize: 24,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: -0.5,
                                ),
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                "Enter your registered email and we'll send you reset instructions.",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: _txtS,
                                  fontSize: 13,
                                  height: 1.6,
                                ),
                              ),
                              const SizedBox(height: 28),

                              Obx(
                                () => CcustomForgotButton(
                                  emailcontroller: controller.emailController,
                                  ontap: controller.resetPassword,
                                  bgColor: _teal,
                                  name: 'Send Reset Link',
                                  isLoading: controller.isLoading.value,
                                ),
                              ),
                              const SizedBox(height: 20),

                              // Back to login
                              BackTologin(
                                ontap: () => Get.back(),
                                bgColor: Colors.transparent,
                                name: 'Back to Login',
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ── App branding (logo + name) ────────────────────────────────
class _AppBranding extends StatelessWidget {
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

// ── Ambient orbs background ───────────────────────────────────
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
