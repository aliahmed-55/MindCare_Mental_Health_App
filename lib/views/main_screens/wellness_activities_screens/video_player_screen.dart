// lib/views/main_screens/wellness_activities_screens/video_player_screen.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mindcare_chatbot/constants/app_colors.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'package:mindcare_chatbot/models/video_model.dart';

class VideoPlayerScreen extends StatefulWidget {
  final VideoModel video;
  const VideoPlayerScreen({super.key, required this.video});

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  late YoutubePlayerController _controller;
  bool _isFullScreen = false;

  @override
  void initState() {
    super.initState();
    _controller = YoutubePlayerController(
      initialVideoId: widget.video.videoId,
      flags: const YoutubePlayerFlags(
        autoPlay: true,
        mute: false,
        enableCaption: false,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = _bc(isDark);
    final bdr = _bd(isDark);
    final txtP = _tp(isDark);
    final txtS = _ts(isDark);

    return YoutubePlayerBuilder(
      onEnterFullScreen: () => setState(() => _isFullScreen = true),
      onExitFullScreen: () => setState(() => _isFullScreen = false),
      player: YoutubePlayer(
        controller: _controller,
        showVideoProgressIndicator: true,
        progressIndicatorColor: _teal,
        progressColors: const ProgressBarColors(
          playedColor: _teal,
          handleColor: _violet,
          bufferedColor: _bgSurface,
          backgroundColor: _bgInput,
        ),
        bottomActions: [
          CurrentPosition(),
          ProgressBar(isExpanded: true),
          RemainingDuration(),
          FullScreenButton(),
        ],
      ),
      builder: (context, player) => Scaffold(
        backgroundColor: _bg(isDark),
        appBar: _isFullScreen
            ? null
            : AppBar(
                backgroundColor: bg,
                elevation: 0,
                surfaceTintColor: Colors.transparent,
                leading: GestureDetector(
                  onTap: () => Get.back(),
                  child: Container(
                    margin: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: isDark
                          ? Colors.white.withOpacity(0.06)
                          : _bgElLight,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: bdr),
                    ),
                    child: Icon(
                      Icons.arrow_back_ios_new_rounded,
                      color: txtS,
                      size: 16,
                    ),
                  ),
                ),
                title: Text(
                  widget.video.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: txtP,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                centerTitle: true,
              ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(color: Colors.black, child: player),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.video.title,
                      style: TextStyle(
                        color: txtP,
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: _violet.withOpacity(0.15),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.play_circle_outline_rounded,
                            color: _violetLight,
                            size: 18,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.video.channelName,
                              style: TextStyle(
                                color: txtP,
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                            Text(
                              'YouTube Channel',
                              style: TextStyle(color: txtS, fontSize: 11),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Divider(
                      color: isDark
                          ? Colors.white.withOpacity(0.06)
                          : _borderLight,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'about_video'.tr,
                      style: TextStyle(
                        color: txtP,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _InfoChip(
                          icon: Icons.smart_display_outlined,
                          label: 'YouTube',
                          color: const Color(0xFFEF4444),
                        ),
                        _InfoChip(
                          icon: Icons.self_improvement_rounded,
                          label: 'Wellness',
                          color: _teal,
                        ),
                        _InfoChip(
                          icon: Icons.spa_outlined,
                          label: 'MindCare',
                          color: _violet,
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: isDark
                              ? [
                                  const Color(0x1A7C3AED),
                                  const Color(0x1200E5CC),
                                ]
                              : [
                                  _violet.withOpacity(0.05),
                                  _teal.withOpacity(0.03),
                                ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isDark
                              ? _violet.withOpacity(0.25)
                              : _borderLight,
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 38,
                            height: 38,
                            decoration: BoxDecoration(
                              color: _accentAmber.withOpacity(0.15),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.lightbulb_outline,
                              color: _accentAmber,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'tip_text'.tr,
                              style: TextStyle(
                                color: txtS,
                                fontSize: 11,
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  const _InfoChip({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    decoration: BoxDecoration(
      color: color.withOpacity(0.10),
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: color.withOpacity(0.30)),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: color, size: 13),
        const SizedBox(width: 5),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: color,
          ),
        ),
      ],
    ),
  );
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
