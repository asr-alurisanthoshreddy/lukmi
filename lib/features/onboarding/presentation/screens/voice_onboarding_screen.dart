import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lukmi/core/theme/app_colors.dart';
import 'package:lukmi/features/auth/presentation/providers/auth_provider.dart';
import 'package:lukmi/features/onboarding/presentation/providers/onboarding_provider.dart';
import 'package:lukmi/features/onboarding/presentation/screens/photo_upload_screen.dart';

class VoiceOnboardingScreen extends ConsumerStatefulWidget {
  const VoiceOnboardingScreen({super.key});

  @override
  ConsumerState<VoiceOnboardingScreen> createState() =>
      _VoiceOnboardingScreenState();
}

class _VoiceOnboardingScreenState extends ConsumerState<VoiceOnboardingScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  final TextEditingController _textEditingController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startOnboardingFlow();
    });
  }

  Future<void> _startOnboardingFlow() async {
    final user = ref.read(authProvider).user;
    if (user != null) {
      final notifier = ref.read(onboardingProvider.notifier);
      await notifier.initOnboarding(user.id);
      notifier.speakCurrentQuestion();
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _textEditingController.dispose();
    super.dispose();
  }

  Future<void> _handleSubmitAnswer() async {
    final user = ref.read(authProvider).user;
    if (user == null) return;

    final notifier = ref.read(onboardingProvider.notifier);

    if (_textEditingController.text.trim().isNotEmpty) {
      notifier.updateTranscription(_textEditingController.text.trim());
    }

    final success = await notifier.submitCurrentAnswer(user.id);

    if (success && mounted) {
      final updatedState = ref.read(onboardingProvider);

      if (updatedState.currentQuestionIndex >= updatedState.questions.length) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => const PhotoUploadScreen(),
          ),
        );
      } else {
        _textEditingController.clear();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final onboardingState = ref.watch(onboardingProvider);
    final notifier = ref.read(onboardingProvider.notifier);
    final currentQ = onboardingState.currentQuestion;

    // Stream real-time recognized words directly into controller
    if (_textEditingController.text != onboardingState.transcription &&
        !onboardingState.isSubmittingAnswer) {
      _textEditingController.text = onboardingState.transcription;
      _textEditingController.selection = TextSelection.fromPosition(
        TextPosition(offset: _textEditingController.text.length),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: Text(
          'Voice Profiling (${onboardingState.selectedLanguage})',
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppColors.primaryText,
          ),
        ),
      ),
      body: SafeArea(
        child: onboardingState.isLoading
            ? const Center(child: CircularProgressIndicator(color: AppColors.pink))
            : currentQ == null
                ? const Center(
                    child: Text(
                      'All questions completed!',
                      style: TextStyle(color: Colors.white),
                    ),
                  )
                : Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20.0, vertical: 12.0),
                    child: Column(
                      children: [
                        // Progress Indicator Bar
                        LinearProgressIndicator(
                          value: (onboardingState.currentQuestionIndex + 1) /
                              onboardingState.questions.length,
                          backgroundColor: AppColors.surface,
                          color: AppColors.pink,
                          minHeight: 6,
                          borderRadius: BorderRadius.circular(3),
                        ),

                        const SizedBox(height: 12),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              currentQ.category,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: AppColors.pink,
                              ),
                            ),
                            Text(
                              'Question ${onboardingState.currentQuestionIndex + 1} of ${onboardingState.questions.length}',
                              style: const TextStyle(
                                fontSize: 12,
                                color: AppColors.mutedText,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 16),

                        // Prominent Question Box
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(18),
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.1),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.pink.withValues(alpha: 0.12),
                                blurRadius: 16,
                                spreadRadius: 1,
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  IconButton(
                                    icon: Icon(
                                      onboardingState.isSpeaking
                                          ? Icons.volume_up
                                          : Icons.volume_up_outlined,
                                      color: AppColors.pink,
                                    ),
                                    onPressed: () => notifier.speakCurrentQuestion(),
                                  ),
                                  const SizedBox(width: 4),
                                  Expanded(
                                    child: Text(
                                      onboardingState.isSpeaking
                                          ? 'Reading question aloud...'
                                          : 'Tap speaker to re-read question',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: onboardingState.isSpeaking
                                            ? AppColors.pink
                                            : AppColors.mutedText,
                                        fontWeight: onboardingState.isSpeaking
                                            ? FontWeight.bold
                                            : FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(
                                currentQ.getLocalizedText(
                                    onboardingState.selectedLanguageCode),
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                  height: 1.35,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 20),

                        // Central Microphone Interaction Area
                        GestureDetector(
                          onTap: () {
                            if (onboardingState.isListening) {
                              notifier.stopListening();
                            } else {
                              notifier.startListening();
                            }
                          },
                          child: AnimatedBuilder(
                            animation: _pulseController,
                            builder: (context, child) {
                              final scale = onboardingState.isListening
                                  ? 1.0 + (_pulseController.value * 0.12)
                                  : 1.0;

                              return Transform.scale(
                                scale: scale,
                                child: Container(
                                  width: 80,
                                  height: 80,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    gradient: onboardingState.isListening
                                        ? AppColors.primaryGradient
                                        : null,
                                    color: onboardingState.isListening
                                        ? null
                                        : AppColors.surface,
                                    boxShadow: onboardingState.isListening
                                        ? [
                                            BoxShadow(
                                              color: AppColors.pink
                                                  .withValues(alpha: 0.6),
                                              blurRadius: 20,
                                              spreadRadius: 4,
                                            )
                                          ]
                                        : [],
                                  ),
                                  child: Icon(
                                    onboardingState.isListening
                                        ? Icons.mic
                                        : Icons.mic_none_rounded,
                                    color: Colors.white,
                                    size: 36,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          onboardingState.isListening
                              ? 'Listening... Words appear in real-time below'
                              : onboardingState.transcription.isNotEmpty
                                  ? 'Paused after 4s silence. Tap mic to add more words.'
                                  : 'Tap microphone to start speaking',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: onboardingState.isListening
                                ? FontWeight.bold
                                : FontWeight.normal,
                            color: onboardingState.isListening
                                ? AppColors.pink
                                : AppColors.mutedText,
                          ),
                        ),

                        const SizedBox(height: 16),

                        // Real-Time Spoken Words Paragraph Box
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: onboardingState.isListening
                                    ? AppColors.pink.withValues(alpha: 0.5)
                                    : Colors.white10,
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        if (onboardingState.isListening)
                                          Container(
                                            margin: const EdgeInsets.only(right: 6),
                                            width: 8,
                                            height: 8,
                                            decoration: const BoxDecoration(
                                              color: AppColors.pink,
                                              shape: BoxShape.circle,
                                            ),
                                          ),
                                        Text(
                                          onboardingState.isListening
                                              ? 'Live Speech Transcription...'
                                              : 'Answer Paragraph (Editable)',
                                          style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold,
                                            color: onboardingState.isListening
                                                ? AppColors.pink
                                                : AppColors.mutedText,
                                          ),
                                        ),
                                      ],
                                    ),
                                    if (onboardingState.transcription.isNotEmpty)
                                      IconButton(
                                        icon: const Icon(Icons.clear,
                                            size: 18, color: AppColors.mutedText),
                                        onPressed: () {
                                          _textEditingController.clear();
                                          notifier.updateTranscription('');
                                        },
                                        constraints: const BoxConstraints(),
                                        padding: EdgeInsets.zero,
                                      ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Expanded(
                                  child: TextField(
                                    controller: _textEditingController,
                                    maxLines: null,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 15,
                                      height: 1.4,
                                    ),
                                    decoration: const InputDecoration(
                                      hintText:
                                          'Speak into microphone or type manually... Words appear immediately as you speak.',
                                      hintStyle: TextStyle(
                                        color: AppColors.mutedText,
                                        fontSize: 13,
                                      ),
                                      border: InputBorder.none,
                                    ),
                                    onChanged: (val) {
                                      notifier.updateTranscription(val);
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 16),

                        // Submit Answer Button (Enabled when transcription is non-empty)
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: (onboardingState.transcription
                                        .trim()
                                        .isEmpty ||
                                    onboardingState.isSubmittingAnswer)
                                ? null
                                : _handleSubmitAnswer,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.pink,
                              foregroundColor: Colors.white,
                              disabledBackgroundColor:
                                  Colors.white.withValues(alpha: 0.1),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                              elevation: 0,
                            ),
                            child: onboardingState.isSubmittingAnswer
                                ? const SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Colors.white,
                                    ),
                                  )
                                : Text(
                                    onboardingState.isLastQuestion
                                        ? 'Submit Final Answer'
                                        : 'Submit Answer & Next Question',
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                          ),
                        ),
                      ],
                    ),
                  ),
      ),
    );
  }
}
