import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:mindcare_chatbot/constants/app_colors.dart';

const _bgDark = Color(0xFF0A0E1A);
const _bgCard = Color(0xFF111827);
const _bgInput = Color(0xFF1C2333);
const _teal = Color(0xFF00E5CC);
const _violet = Color(0xFF7C3AED);
const _accentGreen = Color(0xFF10B981);
const _accentBlue = Color(0xFF3B82F6);
const _accentOrange = Color(0xFFF97316);
const _accentRed = Color(0xFFF43F5E);
const _txtPDark = Color(0xFFF0F4FF);
const _txtSDark = Color(0xFF8B9CC8);
const _txtMDark = Color(0xFF4B5A7A);
const _glass = Color(0x22FFFFFF);

// ── Light palette ─────────────────────────────────────────────
const _bgLight = Color(0xFFF5F3FF);
const _bgCardLight = Color(0xFFFFFFFF);
const _bgElLight = Color(0xFFEEF2FF);
const _bgInputLight = Color(0xFFF0F4FF);
const _txtPLight = Color(0xFF1E1B4B);
const _txtSLight = Color(0xFF6B7280);
const _txtMLight = Color(0xFF9CA3AF);
const _borderLight = Color(0xFFDDD6FE);

// ── Helpers ───────────────────────────────────────────────────
Color _tp(bool d) => d ? _txtPDark : _txtPLight;
Color _ts(bool d) => d ? _txtSDark : _txtSLight;
Color _tm(bool d) => d ? _txtMDark : _txtMLight;
Color _bc(bool d) => d ? _bgCard : _bgCardLight;
Color _bi(bool d) => d ? _bgInput : _bgInputLight;
Color _bd(bool d) => d ? _glass : _borderLight.withOpacity(0.6);
Color _bg(bool d) => d ? _bgDark : _bgLight;
Color _el(bool d) => d ? const Color(0xFF1A2236) : _bgElLight;

class EmergencyCountdownTimer extends StatefulWidget {
  final int seconds;
  final VoidCallback onComplete;
  final VoidCallback? onCancel;
  final VoidCallback? onWhatsApp;

  const EmergencyCountdownTimer({
    super.key,
    required this.seconds,
    required this.onComplete,
    this.onCancel,
    this.onWhatsApp,
  });

  @override
  State<EmergencyCountdownTimer> createState() =>
      _EmergencyCountdownTimerState();
}

class _EmergencyCountdownTimerState extends State<EmergencyCountdownTimer>
    with TickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: Duration(seconds: widget.seconds),
    );
    _anim = Tween<double>(begin: 1.0, end: 0.0).animate(_ctrl);
    _ctrl.forward();
    _ctrl.addStatusListener((s) {
      if (s == AnimationStatus.completed) widget.onComplete();
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Dialog(
      backgroundColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: _bc(isDark),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colors.red.withOpacity(0.35)),
          boxShadow: [
            BoxShadow(
              color: Colors.red.withOpacity(0.20),
              blurRadius: 24,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'emergency_countdown'.tr,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Colors.red,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'countdown_msg'.tr,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: _ts(isDark)),
            ),
            const SizedBox(height: 24),

            AnimatedBuilder(
              animation: _anim,
              builder: (_, __) => Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 120,
                    height: 120,
                    child: CircularProgressIndicator(
                      value: _anim.value,
                      strokeWidth: 7,
                      backgroundColor: Colors.white.withOpacity(
                        isDark ? 0.06 : 0.10,
                      ),
                      valueColor: const AlwaysStoppedAnimation(Colors.red),
                    ),
                  ),
                  Text(
                    '${(_anim.value * widget.seconds).ceil()}',
                    style: const TextStyle(
                      fontSize: 38,
                      fontWeight: FontWeight.w800,
                      color: Colors.red,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      _ctrl.stop();
                      widget.onCancel?.call();
                      Get.back();
                    },
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      side: BorderSide(color: _bd(isDark)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: Text(
                      'cancel_upper'.tr,
                      style: TextStyle(
                        color: _ts(isDark),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                if (widget.onWhatsApp != null) ...[
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        _ctrl.stop();
                        Get.back();
                        widget.onWhatsApp!();
                      },
                      icon: const FaIcon(FontAwesomeIcons.whatsapp, size: 16),
                      label: Text(
                        'whatsapp_upper'.tr,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green.shade600,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 10),
            Text(
              'whatsapp_note'.tr,
              style: TextStyle(fontSize: 12, color: _ts(isDark)),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
