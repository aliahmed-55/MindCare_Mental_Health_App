import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mindcare_chatbot/constants/app_colors.dart';
import 'package:mindcare_chatbot/viewmodels/login_controller.dart';
import 'package:mindcare_chatbot/routes/app_routes.dart';
import 'package:mindcare_chatbot/views/home_screen.dart';
import 'package:mindcare_chatbot/views/login_screens/forgot_screen.dart';
import 'package:mindcare_chatbot/views/login_screens/signup_screen.dart';
import 'package:mindcare_chatbot/services/auth_services.dart';
import 'package:mindcare_chatbot/widgets/authentication_screens/custom_login_screen2.dart';
import 'package:mindcare_chatbot/widgets/authentication_screens/custom_login_screen1.dart';

// ─── Palette ──────────────────────────────────────────────────
const _bg = Color(0xFF0A0E1A);
const _bgCard = Color(0xFF111827);
const _bgEl = Color(0xFF1A2236);
const _teal = Color(0xFF00E5CC);
const _violet = Color(0xFF7C3AED);
const _rose = Color(0xFFFF4D8D);
const _txtP = Color(0xFFF0F4FF);
const _txtS = Color(0xFF8B9CC8);
const _glass = Color(0x22FFFFFF);

// ================================================================
// LOGIN SCREEN
// ================================================================
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    final LoginController controller = Get.put(LoginController());

    return Scaffold(
      backgroundColor: _bg,
      body: Stack(
        children: [
          // Ambient orbs
          _AmbientOrbs(),

          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final width = constraints.maxWidth;
                final height = constraints.maxHeight;
                final cardW = width < 600
                    ? width * 0.92
                    : width < 1000
                    ? 480.0
                    : 420.0;

                return Center(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(vertical: 24),
                    child: Column(
                      children: [
                        // ── Logo + App name ──────────────────────────
                        _AppBranding(),

                        const SizedBox(height: 32),

                        // ── Glass auth card ──────────────────────────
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
                              width: 1,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: _violet.withOpacity(0.18),
                                blurRadius: 40,
                                offset: const Offset(0, 16),
                              ),
                            ],
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // Headline
                              const Text(
                                'Welcome Back! 👋',
                                style: TextStyle(
                                  color: _txtP,
                                  fontSize: 24,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: -0.5,
                                ),
                              ),
                              const SizedBox(height: 6),
                              const Text(
                                'Sign in to continue your wellness journey',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: _txtS,
                                  fontSize: 13,
                                  height: 1.5,
                                ),
                              ),
                              const SizedBox(height: 28),

                              // ── Fields + Login button ──────────────
                              Obx(
                                () => CustomLoginButton(
                                  onTap: controller.login,
                                  bgcolor: _violet,
                                  emailController: controller.emailController,
                                  passwordController:
                                      controller.passwordController,
                                  isLoading: controller.isLoading.value,
                                ),
                              ),

                              const SizedBox(height: 16),

                              // Forgot Password
                              CustomForgotButton(
                                ontap: () => Get.toNamed(AppRoutes.forgot),
                              ),

                              const SizedBox(height: 24),

                              // Divider row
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
                                      "Don't have an account?",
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

                              // Sign Up link button
                              CustomSignUpButton(
                                ontap: () => Get.toNamed(AppRoutes.signup),
                              ),

                              const SizedBox(height: 24),

                              // OR divider
                              Row(
                                children: [
                                  Expanded(
                                    child: Container(
                                      height: 1,
                                      color: Colors.white.withOpacity(0.08),
                                    ),
                                  ),
                                  const Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 12,
                                    ),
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
                                    child: Container(
                                      height: 1,
                                      color: Colors.white.withOpacity(0.08),
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 16),

                              Obx(
                                () => GestureDetector(
                                  onTap: controller.isGuestLoading.value
                                      ? null
                                      : controller.continueAsGuest,
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 200),
                                    width: double.infinity,
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 14,
                                    ),
                                    decoration: BoxDecoration(
                                      color: controller.isGuestLoading.value
                                          ? Colors.white.withOpacity(0.03)
                                          : Colors.white.withOpacity(0.05),
                                      borderRadius: BorderRadius.circular(14),
                                      border: Border.all(
                                        color: Colors.white.withOpacity(0.18),
                                        width: 1.2,
                                      ),
                                    ),
                                    child: Center(
                                      child: controller.isGuestLoading.value
                                          ? const SizedBox(
                                              width: 21,
                                              height: 21,
                                              child: CircularProgressIndicator(
                                                color: _txtS,
                                                strokeWidth: 2.3,
                                              ),
                                            )
                                          : const Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Icon(
                                                  Icons.person_outline_rounded,
                                                  color: _txtS,
                                                  size: 18,
                                                ),
                                                SizedBox(width: 8),
                                                Text(
                                                  'Continue as Guest',
                                                  style: TextStyle(
                                                    color: _txtS,
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ],
                                            ),
                                    ),
                                  ),
                                ),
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

// ── App Branding (logo + name) ────────────────────────────────
class _AppBranding extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Column(
    children: [
      // Logo circle
      Container(
        width: 72,
        height: 72,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            colors: [_violet.withOpacity(0.2), _teal.withOpacity(0.1)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          border: Border.all(color: Colors.white.withOpacity(0.12), width: 1.5),
          boxShadow: [
            BoxShadow(
              color: _violet.withOpacity(0.3),
              blurRadius: 24,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Image.asset(
            'assets/images/MindCare logo.png',
            fit: BoxFit.contain,
          ),
        ),
      ),
      const SizedBox(height: 12),
      // Gradient app name
      ShaderMask(
        shaderCallback: (b) => const LinearGradient(
          colors: [_violet, _teal],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ).createShader(b),
        child: const Text(
          'MindCare',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w800,
            letterSpacing: -1,
            color: Colors.white,
          ),
        ),
      ),
    ],
  );
}

// ── Ambient orbs ─────────────────────────────────────────────
class _AmbientOrbs extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Stack(
    children: [
      Positioned(
        top: -70,
        left: -50,
        child: Container(
          width: 250,
          height: 250,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [_violet.withOpacity(0.22), Colors.transparent],
            ),
          ),
        ),
      ),
      Positioned(
        bottom: -60,
        right: -50,
        child: Container(
          width: 220,
          height: 220,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [_teal.withOpacity(0.14), Colors.transparent],
            ),
          ),
        ),
      ),
    ],
  );
}

// ================================================================
// CustomLoginButton
// lib/widgets/authentication_screens/custom_login_screen1.dart
// ================================================================
class CustomLoginButton extends StatelessWidget {
  final VoidCallback onTap;
  final Color bgcolor;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final bool isLoading;

  const CustomLoginButton({
    super.key,
    required this.onTap,
    required this.bgcolor,
    required this.emailController,
    required this.passwordController,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) => Column(
    children: [
      _darkField(
        controller: emailController,
        label: 'Email',
        icon: Icons.email_outlined,
      ),
      const SizedBox(height: 14),
      _darkField(
        controller: passwordController,
        label: 'Password',
        icon: Icons.lock_outline_rounded,
        obscure: true,
      ),
      const SizedBox(height: 22),
      _gradientButton(
        text: 'Login',
        onTap: isLoading ? null : onTap,
        isLoading: isLoading,
      ),
    ],
  );
}

// ── Gradient action button ────────────────────────────────────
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
                color: _violet.withOpacity(0.4),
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

// ================================================================
// CustomForgotButton
// lib/widgets/authentication_screens/custom_login_screen2.dart
// ================================================================
class CustomForgotButton extends StatelessWidget {
  final VoidCallback ontap;
  const CustomForgotButton({super.key, required this.ontap});

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: ontap,
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: _teal.withOpacity(0.08),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: _teal.withOpacity(0.25)),
      ),
      child: const Text(
        'Forgot Password?',
        style: TextStyle(
          color: _teal,
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
  );
}

// ── CustomSignUpButton ────────────────────────────────────────
class CustomSignUpButton extends StatelessWidget {
  final VoidCallback ontap;
  const CustomSignUpButton({super.key, required this.ontap});

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: ontap,
    child: Container(
      height: 50,
      width: double.infinity,
      decoration: BoxDecoration(
        color: _teal.withOpacity(0.10),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _teal.withOpacity(0.4)),
      ),
      child: const Center(
        child: Text(
          'Create an Account',
          style: TextStyle(
            color: _teal,
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    ),
  );
}
