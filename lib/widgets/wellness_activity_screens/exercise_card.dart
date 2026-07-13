import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mindcare_chatbot/constants/app_colors.dart';
import 'package:mindcare_chatbot/viewmodels/wellness_controller.dart';
import 'package:mindcare_chatbot/models/exercise_card_model.dart';

class ExerciseDetailScreen extends StatefulWidget {
  final ExerciseCardModel data;
  const ExerciseDetailScreen({super.key, required this.data});

  @override
  State<ExerciseDetailScreen> createState() => _ExerciseDetailScreenState();
}

class _ExerciseDetailScreenState extends State<ExerciseDetailScreen> {
  final controller = Get.find<WellnessController>();

  String _fmt(Duration d) {
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final hasAudio =
        widget.data.cloudinaryUrl != null &&
        widget.data.cloudinaryUrl!.isNotEmpty;
    final bg = _bc(isDark);
    final bdr = _bd(isDark);
    final txtP = _tp(isDark);
    final txtS = _ts(isDark);

    return Scaffold(
      backgroundColor: _bg(isDark),
      appBar: AppBar(
        backgroundColor: bg,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: Container(
            margin: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: isDark ? Colors.white.withOpacity(0.06) : _bgElLight,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: bdr),
            ),
            child: Icon(
              Icons.arrow_back_ios_new_rounded,
              color: _ts(isDark),
              size: 16,
            ),
          ),
        ),
        title: Text(
          widget.data.title,
          style: TextStyle(
            color: txtP,
            fontSize: 20,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.5,
          ),
        ),
        centerTitle: true,
      ),
      body: Container(
        color: _bg(isDark),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Container(
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: bdr),
            ),
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Hero image
                Container(
                  height: 160,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: _violet.withOpacity(0.10),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Image.asset(
                    widget.data.imagePath,
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  widget.data.title,
                  style: TextStyle(
                    color: txtP,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  widget.data.description,
                  style: TextStyle(color: txtS, fontSize: 14, height: 1.5),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),

                // Slider
                Obx(() {
                  final playing =
                      controller.currentPlayingId.value == widget.data.title;
                  final pos = playing
                      ? controller.currentPosition.value
                      : Duration.zero;
                  final dur = playing
                      ? controller.totalDuration.value
                      : Duration.zero;
                  final maxV = dur.inSeconds > 0
                      ? dur.inSeconds.toDouble()
                      : 1.0;

                  return Column(
                    children: [
                      SliderTheme(
                        data: SliderTheme.of(context).copyWith(
                          activeTrackColor: _violet,
                          inactiveTrackColor: Colors.white.withOpacity(0.10),
                          thumbColor: _teal,
                          overlayColor: _teal.withOpacity(0.15),
                          trackHeight: 3,
                        ),
                        child: Slider(
                          value: pos.inSeconds.toDouble().clamp(0, maxV),
                          max: maxV,
                          onChanged: hasAudio
                              ? (v) => controller.seekTo(
                                  Duration(seconds: v.toInt()),
                                )
                              : null,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              _fmt(pos),
                              style: TextStyle(
                                fontSize: 12,
                                color: _ts(isDark),
                              ),
                            ),
                            Text(
                              _fmt(dur),
                              style: TextStyle(
                                fontSize: 12,
                                color: _ts(isDark),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                }),
                const SizedBox(height: 10),

                // Controls
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    IconButton(
                      icon: Icon(
                        Icons.replay_10_rounded,
                        color: _ts(isDark),
                        size: 32,
                      ),
                      onPressed: hasAudio
                          ? () {
                              final np =
                                  controller.currentPosition.value -
                                  const Duration(seconds: 10);
                              controller.seekTo(
                                np.isNegative ? Duration.zero : np,
                              );
                            }
                          : null,
                    ),
                    Obx(() {
                      final playing =
                          controller.currentPlayingId.value ==
                              widget.data.title &&
                          controller.isPlaying.value;
                      final loading = controller.isAudioLoading.value;
                      return GestureDetector(
                        onTap: loading
                            ? null
                            : () => controller.playAudio(widget.data),
                        child: loading
                            ? Container(
                                width: 64,
                                height: 64,
                                decoration: BoxDecoration(
                                  color: _violet.withOpacity(0.15),
                                  shape: BoxShape.circle,
                                ),
                                child: const Center(
                                  child: SizedBox(
                                    width: 28,
                                    height: 28,
                                    child: CircularProgressIndicator(
                                      color: _teal,
                                      strokeWidth: 2.5,
                                    ),
                                  ),
                                ),
                              )
                            : Container(
                                width: 64,
                                height: 64,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: hasAudio
                                      ? const LinearGradient(
                                          colors: [_violet, _teal],
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                        )
                                      : null,
                                  color: hasAudio
                                      ? null
                                      : Colors.white.withOpacity(0.08),
                                  boxShadow: hasAudio
                                      ? [
                                          BoxShadow(
                                            color: _violet.withOpacity(0.40),
                                            blurRadius: 16,
                                            offset: const Offset(0, 5),
                                          ),
                                        ]
                                      : null,
                                ),
                                child: Icon(
                                  playing
                                      ? Icons.pause_rounded
                                      : Icons.play_arrow_rounded,
                                  size: 36,
                                  color: hasAudio ? Colors.white : _tm(isDark),
                                ),
                              ),
                      );
                    }),
                    IconButton(
                      icon: Icon(
                        Icons.forward_10_rounded,
                        color: _ts(isDark),
                        size: 32,
                      ),
                      onPressed: hasAudio
                          ? () => controller.seekTo(
                              controller.currentPosition.value +
                                  const Duration(seconds: 10),
                            )
                          : null,
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                if (!hasAudio)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: _accentAmber.withOpacity(0.10),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: _accentAmber.withOpacity(0.35)),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.info_outline_rounded,
                          color: _accentAmber,
                          size: 16,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'no_audio'.tr,
                          style: const TextStyle(
                            color: _accentAmber,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ── Dark palette ──────────────────────────────────────────────
const _bgDark = Color(0xFF0A0E1A);
const _bgCard = Color(0xFF111827);
const _bgSurface = Color(0xFF162032);
const _bgInput = Color(0xFF1C2333);
const _teal = Color(0xFF00E5CC);
const _violet = Color(0xFF7C3AED);
const _violetLight = Color(0xFFA855F7);
const _accentGreen = Color(0xFF10B981);
const _accentBlue = Color(0xFF3B82F6);
const _accentAmber = Color(0xFFFFB547);
const _txtPDark = Color(0xFFF0F4FF);
const _txtSDark = Color(0xFF8B9CC8);
const _txtMDark = Color(0xFF4B5A7A);
const _glass = Color(0x22FFFFFF);

// ── Light palette ─────────────────────────────────────────────
const _bgLight = Color(0xFFF5F3FF);
const _bgCardLight = Color(0xFFFFFFFF);
const _bgElLight = Color(0xFFEEF2FF);
const _txtPLight = Color(0xFF1E1B4B);
const _txtSLight = Color(0xFF6B7280);
const _txtMLight = Color(0xFF9CA3AF);
const _borderLight = Color(0xFFDDD6FE);

// ── Helpers ───────────────────────────────────────────────────
Color _tp(bool d) => d ? _txtPDark : _txtPLight;
Color _ts(bool d) => d ? _txtSDark : _txtSLight;
Color _tm(bool d) => d ? _txtMDark : _txtMLight;
Color _bc(bool d) => d ? _bgCard : _bgCardLight;
Color _bd(bool d) => d ? _glass : _borderLight.withOpacity(0.6);
Color _bg(bool d) => d ? _bgDark : _bgLight;
Color _el(bool d) => d ? _bgInput : _bgElLight;
