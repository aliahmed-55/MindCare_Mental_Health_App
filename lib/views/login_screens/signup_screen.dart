import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mindcare_chatbot/viewmodels/signup_controller.dart';
import 'package:mindcare_chatbot/views/home_screen.dart';
import 'package:mindcare_chatbot/views/login_screens/login_screen.dart';
import 'package:mindcare_chatbot/widgets/authentication_screens/custom_signup_screen.dart';

// ─── Palette ──────────────────────────────────────────────────
const _bg = Color(0xFF0A0E1A);
const _bgEl = Color(0xFF1A2236);
const _teal = Color(0xFF00E5CC);
const _violet = Color(0xFF7C3AED);
const _rose = Color(0xFFFF4D8D);
const _txtP = Color(0xFFF0F4FF);
const _txtS = Color(0xFF8B9CC8);
const _glass = Color(0x22FFFFFF);

// ================================================================
// SIGNUP SCREEN
// ================================================================
class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final SignupController controller = Get.put(SignupController());

    return Scaffold(
      backgroundColor: _bg,
      body: Stack(
        children: [
          _AmbientOrbs(topColor: _rose, bottomColor: _violet),

          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final width = constraints.maxWidth;
                final height = constraints.maxHeight;
                final cardW = width < 600
                    ? width * 0.92
                    : width < 1000
                    ? 500.0
                    : 440.0;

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
                            vertical: 30,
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
                                color: _rose.withOpacity(0.15),
                                blurRadius: 40,
                                offset: const Offset(0, 16),
                              ),
                            ],
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text(
                                'Create Account ✨',
                                style: TextStyle(
                                  color: _txtP,
                                  fontSize: 24,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: -0.5,
                                ),
                              ),
                              const SizedBox(height: 6),
                              const Text(
                                'Start your mental health journey today',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: _txtS,
                                  fontSize: 13,
                                  height: 1.5,
                                ),
                              ),
                              const SizedBox(height: 28),

                              // Name
                              _AuthTextField(
                                label: 'Full Name',
                                controller: controller.nameController,
                                icon: Icons.person_outline_rounded,
                              ),
                              const SizedBox(height: 12),

                              // Email
                              _AuthTextField(
                                label: 'Email',
                                controller: controller.emailController,
                                icon: Icons.email_outlined,
                              ),
                              const SizedBox(height: 12),

                              // Password
                              _AuthTextField(
                                label: 'Password',
                                controller: controller.passwordController,
                                icon: Icons.lock_outline_rounded,
                                obscure: true,
                              ),
                              const SizedBox(height: 26),

                              // Sign Up button
                              CustomSignupScreen(
                                ontap: controller.signup,
                                bgcolor: _rose,
                                name: 'Sign Up',
                              ),
                              const SizedBox(height: 22),

                              // Divider
                              Row(
                                children: [
                                  Expanded(
                                    child: Container(
                                      height: 1,
                                      color: Colors.white.withOpacity(0.08),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                    ),
                                    child: Text(
                                      'Already have an account?',
                                      style: TextStyle(
                                        color: _txtS.withOpacity(0.8),
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Container(
                                      height: 1,
                                      color: Colors.white.withOpacity(0.08),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),

                              // Login link
                              CustomLoginSignupScreen(
                                ontap: () => Get.back(),
                                bgcolor: Colors.transparent,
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

// ── Reusable dark text field ──────────────────────────────────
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
