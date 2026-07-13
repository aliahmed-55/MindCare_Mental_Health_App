import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mindcare_chatbot/viewmodels/mood_detector_controller.dart';

// ── Dark palette ──────────────────────────────────────────────
const _bgDark = Color(0xFF0A0E1A);
const _bgCard = Color(0xFF111827);
const _bgEl = Color(0xFF1A2236);
const _teal = Color(0xFF00E5CC);
const _violet = Color(0xFF7C3AED);
const _rose = Color(0xFFFF4D8D);
const _amber = Color(0xFFFFB547);
const _green = Color(0xFF10B981);
const _txtPDark = Color(0xFFF0F4FF);
const _txtSDark = Color(0xFF8B9CC8);
const _glass = Color(0x22FFFFFF);

// ── Light palette ─────────────────────────────────────────────
const _bgLight = Color(0xFFF5F3FF);
const _bgCardLight = Color(0xFFFFFFFF);
const _bgElLight = Color(0xFFEEF2FF);
const _txtPLight = Color(0xFF1E1B4B);
const _txtSLight = Color(0xFF6B7280);
const _borderLight = Color(0xFFDDD6FE);

// ── Helpers ───────────────────────────────────────────────────
Color _tp(bool d) => d ? _txtPDark : _txtPLight;
Color _ts(bool d) => d ? _txtSDark : _txtSLight;
Color _bc(bool d) => d ? _bgCard : _bgCardLight;
Color _el(bool d) => d ? _bgEl : _bgElLight;
Color _bd(bool d) => d ? _glass : _borderLight.withOpacity(0.6);
Color _bg(bool d) => d ? _bgDark : _bgLight;

// ════════════════════════════════════════════════════════════
class MoodDetectorScreen extends StatelessWidget {
  MoodDetectorScreen({super.key});

  final controller = Get.put(MoodDetectorController());

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: _bg(isDark),
      appBar: _buildAppBar(context, isDark),
      body: Obx(() {
        switch (controller.currentStep.value) {
          case DetectionStep.idle:
            return _IdleStep(controller: controller, isDark: isDark);
          case DetectionStep.facial:
            return _FacialStep(controller: controller, isDark: isDark);
          case DetectionStep.quiz:
            return _QuizStep(controller: controller, isDark: isDark);
          case DetectionStep.result:
            return _ResultStep(controller: controller, isDark: isDark);
        }
      }),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context, bool isDark) {
    final txtP = _tp(isDark);
    final txtS = _ts(isDark);
    final bdr = _bd(isDark);

    return AppBar(
      backgroundColor: _bc(isDark),
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      leading: GestureDetector(
        onTap: () {
          if (controller.currentStep.value != DetectionStep.idle) {
            controller.reset();
          } else {
            Get.back();
          }
        },
        child: Container(
          margin: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: isDark ? Colors.white.withOpacity(0.06) : _bgElLight,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: bdr),
          ),
          child: Icon(Icons.arrow_back_ios_new_rounded, color: txtS, size: 16),
        ),
      ),
      title: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(11),
              gradient: const LinearGradient(
                colors: [_violet, _teal],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: const Center(
              child: Icon(
                Icons.face_retouching_natural_rounded,
                color: Colors.white,
                size: 20,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Mood Analysis',
                  style: TextStyle(
                    color: txtP,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.5,
                  ),
                ),
                Text(
                  '3-layer emotional assessment',
                  style: TextStyle(color: txtS, fontSize: 11),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
      // Step indicator
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(48),
        child: Obx(
          () => _StepIndicator(
            currentStep: controller.currentStep.value,
            isDark: isDark,
          ),
        ),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════
//  Step Indicator
// ════════════════════════════════════════════════════════════
class _StepIndicator extends StatelessWidget {
  final DetectionStep currentStep;
  final bool isDark;

  const _StepIndicator({required this.currentStep, required this.isDark});

  @override
  Widget build(BuildContext context) {
    final steps = ['Photo', 'Feel', 'Result'];
    final activeIndex = currentStep.index == 0 ? -1 : currentStep.index - 1;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: _bd(isDark))),
      ),
      child: Row(
        children: List.generate(steps.length * 2 - 1, (i) {
          if (i.isOdd) {
            // Connector line
            final stepIdx = i ~/ 2;
            final isCompleted = stepIdx < activeIndex;
            return Expanded(
              child: Container(
                height: 2,
                margin: const EdgeInsets.symmetric(horizontal: 4),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(1),
                  color: isCompleted ? _teal : _bd(isDark),
                ),
              ),
            );
          }

          final stepIdx = i ~/ 2;
          final isActive = stepIdx == activeIndex;
          final isCompleted = stepIdx < activeIndex;

          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: 26,
                height: 26,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isCompleted
                      ? _teal
                      : isActive
                      ? _violet.withOpacity(0.18)
                      : _el(isDark),
                  border: Border.all(
                    color: isCompleted
                        ? _teal
                        : isActive
                        ? _violet
                        : _bd(isDark),
                    width: isActive ? 2 : 1,
                  ),
                ),
                child: Center(
                  child: isCompleted
                      ? const Icon(
                          Icons.check_rounded,
                          color: Colors.white,
                          size: 13,
                        )
                      : Text(
                          '${stepIdx + 1}',
                          style: TextStyle(
                            color: isActive ? _violet : _ts(isDark),
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                ),
              ),
              const SizedBox(height: 3),
              Text(
                steps[stepIdx],
                style: TextStyle(
                  fontSize: 9,
                  color: isActive ? _violet : _ts(isDark),
                  fontWeight: isActive ? FontWeight.w700 : FontWeight.w400,
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════
//  IDLE STEP — Welcome / Start
// ════════════════════════════════════════════════════════════
class _IdleStep extends StatelessWidget {
  final MoodDetectorController controller;
  final bool isDark;

  const _IdleStep({required this.controller, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const SizedBox(height: 20),

          // Hero illustration
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: _bc(isDark),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: _violet.withOpacity(0.3)),
              boxShadow: [
                BoxShadow(
                  color: _violet.withOpacity(0.1),
                  blurRadius: 24,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [_violet, _teal],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: const Icon(
                    Icons.face_retouching_natural_rounded,
                    color: Colors.white,
                    size: 40,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Holistic Mood Analysis',
                  style: TextStyle(
                    color: _tp(isDark),
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                Text(
                  'A 3-layer approach that combines facial expression, '
                  'how you actually feel inside, and your physical state '
                  'to give you an accurate mood reading.',
                  style: TextStyle(
                    color: _ts(isDark),
                    fontSize: 13,
                    height: 1.6,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // How it works cards
          _HowItWorksRow(isDark: isDark),

          const SizedBox(height: 24),

          // Disclaimer
          _DisclaimerBox(isDark: isDark),

          const SizedBox(height: 32),

          // Start buttons
          Obx(() {
            if (!controller.isModelsReady.value) {
              return Column(
                children: [
                  const CircularProgressIndicator(
                    color: _violet,
                    strokeWidth: 2,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Preparing AI models...',
                    style: TextStyle(color: _ts(isDark), fontSize: 13),
                  ),
                ],
              );
            }

            return Column(
              children: [
                _PrimaryButton(
                  label: 'Take a Selfie',
                  icon: Icons.camera_alt_rounded,
                  onTap: () => controller.pickImage(ImageSource.camera),
                ),
                const SizedBox(height: 12),
                _SecondaryButton(
                  label: 'Choose from Gallery',
                  icon: Icons.photo_library_rounded,
                  isDark: isDark,
                  onTap: () => controller.pickImage(ImageSource.gallery),
                ),
              ],
            );
          }),

          const SizedBox(height: 30),
        ],
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════
//  FACIAL STEP — Show result of model
// ════════════════════════════════════════════════════════════
class _FacialStep extends StatelessWidget {
  final MoodDetectorController controller;
  final bool isDark;

  const _FacialStep({required this.controller, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Obx(
        () => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Section header
            _SectionHeader(
              step: '1 / 3',
              title: 'Facial Expression',
              subtitle: 'AI reads your facial signals',
              isDark: isDark,
              color: _violet,
            ),
            const SizedBox(height: 16),

            // Image preview
            if (controller.selectedImage.value != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.file(
                  controller.selectedImage.value!,
                  width: double.infinity,
                  height: 260,
                  fit: BoxFit.cover,
                ),
              ),

            const SizedBox(height: 16),

            // Processing / Result
            if (controller.isProcessing.value)
              _ProcessingCard(
                isDark: isDark,
                label: 'Analyzing facial expression...',
              )
            else if (controller.errorText.value.isNotEmpty)
              _ErrorCard(
                isDark: isDark,
                message: controller.errorText.value,
                onRetry: () {
                  controller.reset();
                },
              )
            else if (controller.facialEmotion.value.isNotEmpty)
              _FacialResultCard(isDark: isDark, controller: controller),

            const SizedBox(height: 16),

            // Facial limitation notice
            _InfoBox(
              isDark: isDark,
              icon: Icons.info_outline_rounded,
              color: _amber,
              text:
                  'Facial expressions only show the outside. '
                  'The next step will help us understand how you truly feel inside.',
            ),

            const SizedBox(height: 28),

            // Continue button
            if (!controller.isProcessing.value &&
                controller.errorText.value.isEmpty)
              _PrimaryButton(
                label: 'Continue to How I Feel',
                icon: Icons.arrow_forward_rounded,
                onTap: controller.proceedToQuiz,
              ),

            // Retry with new photo
            const SizedBox(height: 12),
            _SecondaryButton(
              label: 'Try Another Photo',
              icon: Icons.refresh_rounded,
              isDark: isDark,
              onTap: controller.reset,
            ),
          ],
        ),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════
//  QUIZ STEP — 3 questions
// ════════════════════════════════════════════════════════════
class _QuizStep extends StatelessWidget {
  final MoodDetectorController controller;
  final bool isDark;

  const _QuizStep({required this.controller, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionHeader(
            step: '2 / 3',
            title: 'How Do You Feel?',
            subtitle: 'Answer honestly — this is the most important part',
            isDark: isDark,
            color: _teal,
          ),
          const SizedBox(height: 20),

          // Q1: Self Mood
          _QuizQuestion(
            isDark: isDark,
            questionNumber: 'Q1',
            question: 'How do you feel emotionally right now?',
            subtitle:
                'Think about what is happening inside, not what you look like',
            color: _violet,
            options: controller.selfMoodOptions,
            selectedIndex: controller.selfMoodIndex,
            onSelect: controller.selectSelfMood,
          ),
          const SizedBox(height: 20),

          // Q2: Sleep
          _QuizQuestion(
            isDark: isDark,
            questionNumber: 'Q2',
            question: 'How was your sleep last night?',
            subtitle: 'Sleep directly affects your mental and emotional state',
            color: _teal,
            options: controller.sleepOptions,
            selectedIndex: controller.sleepIndex,
            onSelect: controller.selectSleep,
          ),
          const SizedBox(height: 20),

          // Q3: Energy
          _QuizQuestion(
            isDark: isDark,
            questionNumber: 'Q3',
            question: 'What is your energy level right now?',
            subtitle:
                'Physical energy is closely linked to emotional wellbeing',
            color: _amber,
            options: controller.energyOptions,
            selectedIndex: controller.energyIndex,
            onSelect: controller.selectEnergy,
          ),
          const SizedBox(height: 32),

          // Scoring info
          _InfoBox(
            isDark: isDark,
            icon: Icons.calculate_outlined,
            color: _violet,
            text:
                'Scoring: Your self-report carries 50% weight, '
                'physical signals 20%, and facial expression 30%. '
                'This ensures your internal state matters most.',
          ),
          const SizedBox(height: 24),

          // Calculate button
          Obx(
            () => _PrimaryButton(
              label: 'See My Mood Result',
              icon: Icons.auto_awesome_rounded,
              onTap: controller.isQuizComplete
                  ? controller.calculateAndShowResult
                  : null,
            ),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════
//  RESULT STEP
// ════════════════════════════════════════════════════════════
class _ResultStep extends StatelessWidget {
  final MoodDetectorController controller;
  final bool isDark;

  const _ResultStep({required this.controller, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final mood = controller.finalMood.value;
      final moodColor = controller.finalMoodColor;
      final emoji = controller.finalMoodEmoji;
      final score = controller.finalScore.value;
      final reason = controller.moodReason.value;

      return SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _SectionHeader(
              step: '3 / 3',
              title: 'Your Mood Result',
              subtitle: 'Combined analysis of all three layers',
              isDark: isDark,
              color: moodColor,
            ),
            const SizedBox(height: 20),

            // Main result card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: _bc(isDark),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: moodColor.withOpacity(0.4)),
                boxShadow: [
                  BoxShadow(
                    color: moodColor.withOpacity(0.14),
                    blurRadius: 24,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Emoji
                  Text(emoji, style: const TextStyle(fontSize: 64)),
                  const SizedBox(height: 12),
                  Text(
                    mood,
                    style: TextStyle(
                      color: moodColor,
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Score bar
                  _ScoreBar(score: score, color: moodColor, isDark: isDark),
                  const SizedBox(height: 16),
                  // Reason
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: moodColor.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: moodColor.withOpacity(0.25)),
                    ),
                    child: Text(
                      reason,
                      style: TextStyle(
                        color: _tp(isDark),
                        fontSize: 13,
                        height: 1.6,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Layer breakdown
            _LayerBreakdown(isDark: isDark, controller: controller),

            const SizedBox(height: 16),

            // Disclaimer
            _DisclaimerBox(isDark: isDark),

            const SizedBox(height: 24),

            // Save button
            if (!controller.isSaved.value)
              Obx(
                () => controller.isProcessing.value
                    ? const Center(
                        child: CircularProgressIndicator(
                          color: _teal,
                          strokeWidth: 2,
                        ),
                      )
                    : _PrimaryButton(
                        label: 'Save to My Mood History',
                        icon: Icons.save_rounded,
                        onTap: controller.saveMoodToApp,
                      ),
              )
            else
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: _green.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: _green.withOpacity(0.35)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.check_circle_rounded,
                      color: _green,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Saved to mood history',
                      style: TextStyle(
                        color: _green,
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),

            const SizedBox(height: 12),

            _SecondaryButton(
              label: 'Start New Analysis',
              icon: Icons.refresh_rounded,
              isDark: isDark,
              onTap: controller.reset,
            ),

            const SizedBox(height: 30),
          ],
        ),
      );
    });
  }
}

// ════════════════════════════════════════════════════════════
//  Sub-widgets
// ════════════════════════════════════════════════════════════

class _SectionHeader extends StatelessWidget {
  final String step;
  final String title;
  final String subtitle;
  final bool isDark;
  final Color color;

  const _SectionHeader({
    required this.step,
    required this.title,
    required this.subtitle,
    required this.isDark,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: color.withOpacity(0.14),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: color.withOpacity(0.35)),
          ),
          child: Text(
            'Step $step',
            style: TextStyle(
              color: color,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: _tp(isDark),
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                subtitle,
                style: TextStyle(color: _ts(isDark), fontSize: 11),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _FacialResultCard extends StatelessWidget {
  final bool isDark;
  final MoodDetectorController controller;

  const _FacialResultCard({required this.isDark, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: _bc(isDark),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: _violet.withOpacity(0.35)),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: _violet.withOpacity(0.12),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.face_rounded, color: _violet, size: 24),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Facial Expression Detected',
                    style: TextStyle(color: _ts(isDark), fontSize: 11),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    controller.facialMoodDisplay,
                    style: TextStyle(
                      color: _tp(isDark),
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  // Confidence bar
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: controller.facialConfidence.value,
                      backgroundColor: _el(isDark),
                      valueColor: const AlwaysStoppedAnimation(_violet),
                      minHeight: 5,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Confidence: ${(controller.facialConfidence.value * 100).toStringAsFixed(0)}%',
                    style: TextStyle(color: _ts(isDark), fontSize: 10),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuizQuestion extends StatelessWidget {
  final bool isDark;
  final String questionNumber;
  final String question;
  final String subtitle;
  final Color color;
  final List<String> options;
  final RxInt selectedIndex;
  final void Function(int) onSelect;

  const _QuizQuestion({
    required this.isDark,
    required this.questionNumber,
    required this.question,
    required this.subtitle,
    required this.color,
    required this.options,
    required this.selectedIndex,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _bc(isDark),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.14),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  questionNumber,
                  style: TextStyle(
                    color: color,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  question,
                  style: TextStyle(
                    color: _tp(isDark),
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            style: TextStyle(color: _ts(isDark), fontSize: 11, height: 1.4),
          ),
          const SizedBox(height: 14),
          Obx(
            () => Column(
              children: List.generate(options.length, (i) {
                final isSelected = selectedIndex.value == i;
                return GestureDetector(
                  onTap: () => onSelect(i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 11,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected ? color.withOpacity(0.12) : _el(isDark),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isSelected
                            ? color.withOpacity(0.6)
                            : _bd(isDark),
                        width: isSelected ? 1.5 : 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            options[i],
                            style: TextStyle(
                              color: isSelected ? _tp(isDark) : _ts(isDark),
                              fontSize: 13,
                              fontWeight: isSelected
                                  ? FontWeight.w700
                                  : FontWeight.w400,
                            ),
                          ),
                        ),
                        AnimatedOpacity(
                          opacity: isSelected ? 1 : 0,
                          duration: const Duration(milliseconds: 180),
                          child: Container(
                            width: 20,
                            height: 20,
                            decoration: BoxDecoration(
                              color: color,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.check_rounded,
                              color: Colors.white,
                              size: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}

class _LayerBreakdown extends StatelessWidget {
  final bool isDark;
  final MoodDetectorController controller;

  const _LayerBreakdown({required this.isDark, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: _bc(isDark),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: _bd(isDark)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Analysis Breakdown',
              style: TextStyle(
                color: _tp(isDark),
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 14),
            _LayerRow(
              isDark: isDark,
              icon: Icons.face_rounded,
              label: 'Facial Expression (30%)',
              value: controller.facialEmotion.value.isEmpty
                  ? 'Not detected'
                  : controller.facialMoodDisplay,
              color: _violet,
            ),
            const SizedBox(height: 10),
            _LayerRow(
              isDark: isDark,
              icon: Icons.favorite_rounded,
              label: 'How You Feel (50%)',
              value: controller.selfMoodIndex.value >= 0
                  ? controller.selfMoodOptions[controller.selfMoodIndex.value]
                  : '-',
              color: _rose,
            ),
            const SizedBox(height: 10),
            _LayerRow(
              isDark: isDark,
              icon: Icons.bolt_rounded,
              label: 'Physical State (20%)',
              value: controller.sleepIndex.value >= 0
                  ? 'Sleep: ${controller.sleepOptions[controller.sleepIndex.value]} • '
                        'Energy: ${controller.energyOptions[controller.energyIndex.value]}'
                  : '-',
              color: _amber,
            ),
          ],
        ),
      ),
    );
  }
}

class _LayerRow extends StatelessWidget {
  final bool isDark;
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _LayerRow({
    required this.isDark,
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: color.withOpacity(0.12),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: 15),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  color: _ts(isDark),
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: TextStyle(color: _tp(isDark), fontSize: 12, height: 1.4),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ScoreBar extends StatelessWidget {
  final double score; // 1-5
  final Color color;
  final bool isDark;

  const _ScoreBar({
    required this.score,
    required this.color,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final normalised = ((score - 1) / 4).clamp(0.0, 1.0);
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: LinearProgressIndicator(
            value: normalised,
            backgroundColor: _el(isDark),
            valueColor: AlwaysStoppedAnimation(color),
            minHeight: 8,
          ),
        ),
        const SizedBox(height: 6),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Very Sad',
              style: TextStyle(color: _ts(isDark), fontSize: 10),
            ),
            Text(
              'Score: ${score.toStringAsFixed(1)} / 5',
              style: TextStyle(
                color: color,
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              'Very Happy',
              style: TextStyle(color: _ts(isDark), fontSize: 10),
            ),
          ],
        ),
      ],
    );
  }
}

class _HowItWorksRow extends StatelessWidget {
  final bool isDark;

  const _HowItWorksRow({required this.isDark});

  @override
  Widget build(BuildContext context) {
    final steps = [
      (Icons.camera_alt_rounded, _violet, 'Step 1', 'Facial\nExpression'),
      (Icons.psychology_rounded, _teal, 'Step 2', 'How You\nFeel Inside'),
      (Icons.auto_awesome_rounded, _amber, 'Step 3', 'Combined\nResult'),
    ];

    return Row(
      children: steps.asMap().entries.map((entry) {
        final i = entry.key;
        final (icon, color, step, label) = entry.value;
        return Expanded(
          child: Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: color.withOpacity(0.25)),
                  ),
                  child: Column(
                    children: [
                      Icon(icon, color: color, size: 24),
                      const SizedBox(height: 8),
                      Text(
                        step,
                        style: TextStyle(
                          color: color,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        label,
                        style: TextStyle(
                          color: _ts(isDark),
                          fontSize: 10,
                          height: 1.4,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
              if (i < steps.length - 1)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: _ts(isDark),
                    size: 12,
                  ),
                ),
            ],
          ),
        );
      }).toList(),
    );
  }
}

class _DisclaimerBox extends StatelessWidget {
  final bool isDark;

  const _DisclaimerBox({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _amber.withOpacity(0.07),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _amber.withOpacity(0.3)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.warning_amber_rounded, color: _amber, size: 18),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'This tool helps you reflect on your emotional state. '
              'It is not a clinical diagnosis. If you feel you need '
              'professional help, please consult a mental health expert.',
              style: TextStyle(color: _ts(isDark), fontSize: 11, height: 1.5),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoBox extends StatelessWidget {
  final bool isDark;
  final IconData icon;
  final Color color;
  final String text;

  const _InfoBox({
    required this.isDark,
    required this.icon,
    required this.color,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withOpacity(0.07),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withOpacity(0.25)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 16),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: TextStyle(color: _ts(isDark), fontSize: 11, height: 1.5),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProcessingCard extends StatelessWidget {
  final bool isDark;
  final String label;

  const _ProcessingCard({required this.isDark, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _bc(isDark),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _bd(isDark)),
      ),
      child: Column(
        children: [
          const CircularProgressIndicator(color: _violet, strokeWidth: 2),
          const SizedBox(height: 12),
          Text(label, style: TextStyle(color: _ts(isDark), fontSize: 13)),
        ],
      ),
    );
  }
}

class _ErrorCard extends StatelessWidget {
  final bool isDark;
  final String message;
  final VoidCallback onRetry;

  const _ErrorCard({
    required this.isDark,
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _rose.withOpacity(0.08),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _rose.withOpacity(0.35)),
      ),
      child: Column(
        children: [
          const Icon(Icons.error_outline_rounded, color: _rose, size: 32),
          const SizedBox(height: 10),
          Text(
            message,
            style: TextStyle(color: _tp(isDark), fontSize: 13),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          TextButton(
            onPressed: onRetry,
            child: const Text(
              'Try Again',
              style: TextStyle(color: _rose, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
//  Buttons
// ─────────────────────────────────────────────
class _PrimaryButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback? onTap;

  const _PrimaryButton({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDisabled = onTap == null;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedOpacity(
        opacity: isDisabled ? 0.45 : 1.0,
        duration: const Duration(milliseconds: 200),
        child: Container(
          width: double.infinity,
          height: 52,
          decoration: BoxDecoration(
            gradient: isDisabled
                ? null
                : const LinearGradient(
                    colors: [_violet, Color(0xFF5B21B6)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
            color: isDisabled ? Colors.grey.withOpacity(0.3) : null,
            borderRadius: BorderRadius.circular(16),
            boxShadow: isDisabled
                ? []
                : [
                    BoxShadow(
                      color: _violet.withOpacity(0.4),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: Colors.white, size: 18),
              const SizedBox(width: 10),
              Text(
                label,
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
    );
  }
}

class _SecondaryButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isDark;
  final VoidCallback? onTap;

  const _SecondaryButton({
    required this.label,
    required this.icon,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 50,
        decoration: BoxDecoration(
          color: _bc(isDark),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: _bd(isDark)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: _ts(isDark), size: 18),
            const SizedBox(width: 10),
            Text(
              label,
              style: TextStyle(
                color: _ts(isDark),
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
