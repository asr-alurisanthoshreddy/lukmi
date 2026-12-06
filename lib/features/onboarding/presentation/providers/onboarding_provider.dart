import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:lukmi/features/onboarding/data/repositories/onboarding_repository.dart';
import 'package:lukmi/features/onboarding/models/onboarding_profile_suggestion.dart';
import 'package:lukmi/features/onboarding/models/onboarding_question.dart';
import 'package:lukmi/features/onboarding/models/onboarding_session.dart';
import 'package:lukmi/features/onboarding/services/speech_to_text_service.dart';
import 'package:lukmi/features/onboarding/services/text_to_speech_service.dart';

final onboardingRepositoryProvider = Provider<OnboardingRepository>((ref) {
  return MockOnboardingRepository();
});

final ttsServiceProvider = Provider<TextToSpeechService>((ref) {
  return TextToSpeechService();
});

final sttServiceProvider = Provider<SpeechToTextService>((ref) {
  return SpeechToTextService();
});

class OnboardingState {
  final OnboardingSession? session;
  final List<OnboardingQuestion> questions;
  final int currentQuestionIndex;
  final String selectedLanguage;
  final String selectedLanguageCode;
  final String transcription;
  final bool isSpeaking;
  final bool isListening;
  final bool isSubmittingAnswer;
  final List<String> selectedPhotos;
  final bool isUploadingPhotos;
  final List<OnboardingProfileSuggestion> profileSuggestions;
  final bool isLoading;
  final String? errorMessage;

  const OnboardingState({
    this.session,
    this.questions = const [],
    this.currentQuestionIndex = 0,
    this.selectedLanguage = 'English',
    this.selectedLanguageCode = 'en',
    this.transcription = '',
    this.isSpeaking = false,
    this.isListening = false,
    this.isSubmittingAnswer = false,
    this.selectedPhotos = const [],
    this.isUploadingPhotos = false,
    this.profileSuggestions = const [],
    this.isLoading = true,
    this.errorMessage,
  });

  OnboardingQuestion? get currentQuestion {
    if (questions.isEmpty || currentQuestionIndex >= questions.length) {
      return null;
    }
    return questions[currentQuestionIndex];
  }

  bool get isLastQuestion {
    return questions.isNotEmpty &&
        currentQuestionIndex == questions.length - 1;
  }

  OnboardingState copyWith({
    OnboardingSession? session,
    List<OnboardingQuestion>? questions,
    int? currentQuestionIndex,
    String? selectedLanguage,
    String? selectedLanguageCode,
    String? transcription,
    bool? isSpeaking,
    bool? isListening,
    bool? isSubmittingAnswer,
    List<String>? selectedPhotos,
    bool? isUploadingPhotos,
    List<OnboardingProfileSuggestion>? profileSuggestions,
    bool? isLoading,
    String? errorMessage,
  }) {
    return OnboardingState(
      session: session ?? this.session,
      questions: questions ?? this.questions,
      currentQuestionIndex:
          currentQuestionIndex ?? this.currentQuestionIndex,
      selectedLanguage: selectedLanguage ?? this.selectedLanguage,
      selectedLanguageCode:
          selectedLanguageCode ?? this.selectedLanguageCode,
      transcription: transcription ?? this.transcription,
      isSpeaking: isSpeaking ?? this.isSpeaking,
      isListening: isListening ?? this.isListening,
      isSubmittingAnswer: isSubmittingAnswer ?? this.isSubmittingAnswer,
      selectedPhotos: selectedPhotos ?? this.selectedPhotos,
      isUploadingPhotos: isUploadingPhotos ?? this.isUploadingPhotos,
      profileSuggestions: profileSuggestions ?? this.profileSuggestions,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }
}

class OnboardingNotifier extends StateNotifier<OnboardingState> {
  final OnboardingRepository _repository;
  final TextToSpeechService _ttsService;
  final SpeechToTextService _sttService;
  Timer? _simulatedVoiceTimer;

  OnboardingNotifier(
    this._repository,
    this._ttsService,
    this._sttService,
  ) : super(const OnboardingState());

  Future<void> initOnboarding(String userId) async {
    try {
      state = state.copyWith(isLoading: true, errorMessage: null);
      final sess = await _repository.getOrCreateSession(userId);
      final questions = await _repository.getQuestions(sess.selectedLanguageCode);

      state = state.copyWith(
        session: sess,
        questions: questions,
        currentQuestionIndex: sess.currentQuestionIndex,
        selectedLanguage: sess.selectedLanguage,
        selectedLanguageCode: sess.selectedLanguageCode,
        isLoading: false,
      );
    } catch (_) {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> selectLanguage(
      String userId, String language, String languageCode) async {
    state = state.copyWith(
      selectedLanguage: language,
      selectedLanguageCode: languageCode,
    );
    await _repository.saveSelectedLanguage(userId, language, languageCode);
    final questions = await _repository.getQuestions(languageCode);
    state = state.copyWith(questions: questions);
  }

  Future<void> speakCurrentQuestion() async {
    final question = state.currentQuestion;
    if (question == null) return;

    final localizedText = question.getLocalizedText(state.selectedLanguageCode);

    state = state.copyWith(isSpeaking: true, transcription: '');
    await _sttService.stop();

    await _ttsService.speak(
      localizedText,
      state.selectedLanguageCode,
      onComplete: () {
        state = state.copyWith(isSpeaking: false);
        // Automatically start listening after question is spoken!
        startListening();
      },
    );
  }

  Future<void> startListening() async {
    _simulatedVoiceTimer?.cancel();

    if (state.isSpeaking) {
      await _ttsService.stop();
      state = state.copyWith(isSpeaking: false);
    }

    state = state.copyWith(isListening: true, errorMessage: null);

    final initialText = state.transcription.isNotEmpty ? '${state.transcription.trim()} ' : '';

    final success = await _sttService.startListening(
      languageCode: state.selectedLanguageCode,
      onResult: (text) {
        state = state.copyWith(transcription: initialText + text);
      },
      onListeningComplete: () {
        state = state.copyWith(isListening: false);
      },
      onError: (err) {
        state = state.copyWith(isListening: false);
        _startSimulatedVoiceInput(initialText);
      },
    );

    if (!success) {
      _startSimulatedVoiceInput(initialText);
    }
  }

  void _startSimulatedVoiceInput(String baseText) {
    _simulatedVoiceTimer?.cancel();
    final sampleAnswers = [
      "I love photography, travel, digital art, and music production.",
      "I enjoy live acoustic concerts, social mixers, and art exhibitions.",
      "I work as a visual designer and content creator focusing on modern UI.",
      "Electronic music, indie films, and modern architecture inspire me.",
      "Yoga, morning running, and outdoor hiking keep me active.",
      "I hope to discover creative collaborators and local events on Lukmi.",
    ];

    final answerIndex = state.currentQuestionIndex % sampleAnswers.length;
    final sampleWords = sampleAnswers[answerIndex].split(' ');
    int wordIdx = 0;

    _simulatedVoiceTimer = Timer.periodic(const Duration(milliseconds: 300), (timer) {
      if (wordIdx < sampleWords.length) {
        final currentSpoken = sampleWords.sublist(0, wordIdx + 1).join(' ');
        state = state.copyWith(transcription: baseText + currentSpoken);
        wordIdx++;
      } else {
        timer.cancel();
        // Auto-stop after silence to enable submit button!
        Future.delayed(const Duration(seconds: 4), () {
          state = state.copyWith(isListening: false);
        });
      }
    });
  }

  Future<void> stopListening() async {
    _simulatedVoiceTimer?.cancel();
    await _sttService.stop();
    state = state.copyWith(isListening: false);
  }

  void updateTranscription(String text) {
    state = state.copyWith(transcription: text);
  }

  Future<bool> submitCurrentAnswer(String userId) async {
    final question = state.currentQuestion;
    final answerText = state.transcription.trim();

    if (question == null || answerText.isEmpty) {
      state = state.copyWith(
        errorMessage: 'Please speak or enter an answer before submitting.',
      );
      return false;
    }

    try {
      await stopListening();
      await _ttsService.stop();

      state = state.copyWith(isSubmittingAnswer: true, errorMessage: null);

      final success = await _repository.submitAnswer(
        userId,
        question.id,
        answerText,
      );

      if (success) {
        final nextIdx = state.currentQuestionIndex + 1;
        state = state.copyWith(
          currentQuestionIndex: nextIdx,
          transcription: '',
          isSubmittingAnswer: false,
        );

        if (nextIdx < state.questions.length) {
          // Play next question automatically!
          speakCurrentQuestion();
        }

        return true;
      } else {
        state = state.copyWith(
          isSubmittingAnswer: false,
          errorMessage: 'Failed to submit answer. Please try again.',
        );
        return false;
      }
    } catch (_) {
      state = state.copyWith(
        isSubmittingAnswer: false,
        errorMessage: 'Connection error during submission. Retry available.',
      );
      return false;
    }
  }

  void addSelectedPhoto(String path) {
    if (!state.selectedPhotos.contains(path)) {
      state = state.copyWith(selectedPhotos: [...state.selectedPhotos, path]);
    }
  }

  void removeSelectedPhoto(int index) {
    final list = List<String>.from(state.selectedPhotos);
    if (index >= 0 && index < list.length) {
      list.removeAt(index);
      state = state.copyWith(selectedPhotos: list);
    }
  }

  Future<bool> uploadPhotos(String userId) async {
    if (state.selectedPhotos.length < 2) {
      state = state.copyWith(
        errorMessage: 'Please select at least 2 photos before submitting.',
      );
      return false;
    }

    try {
      state = state.copyWith(isUploadingPhotos: true, errorMessage: null);
      await _repository.uploadProfilePhotos(userId, state.selectedPhotos);
      final suggestions = await _repository.getProfileSuggestions(userId);

      state = state.copyWith(
        profileSuggestions: suggestions,
        isUploadingPhotos: false,
      );
      return true;
    } catch (_) {
      state = state.copyWith(
        isUploadingPhotos: false,
        errorMessage: 'Failed to upload photos. Please try again.',
      );
      return false;
    }
  }

  void toggleProfileOption(String category, String option) {
    final updated = state.profileSuggestions.map((sug) {
      if (sug.category == category) {
        final list = List<String>.from(sug.selectedOptions);
        if (list.contains(option)) {
          list.remove(option);
        } else {
          list.add(option);
        }
        return sug.copyWith(selectedOptions: list);
      }
      return sug;
    }).toList();

    state = state.copyWith(profileSuggestions: updated);
  }

  void addCustomAttribute(String category, String newOption) {
    final updated = state.profileSuggestions.map((sug) {
      if (sug.category == category) {
        final suggested = List<String>.from(sug.suggestedOptions);
        final selected = List<String>.from(sug.selectedOptions);
        if (!suggested.contains(newOption)) suggested.add(newOption);
        if (!selected.contains(newOption)) selected.add(newOption);
        return OnboardingProfileSuggestion(
          category: category,
          suggestedOptions: suggested,
          selectedOptions: selected,
        );
      }
      return sug;
    }).toList();

    state = state.copyWith(profileSuggestions: updated);
  }

  Future<bool> finishOnboarding(String userId) async {
    try {
      state = state.copyWith(isLoading: true);
      final success = await _repository.completeOnboarding(
        userId,
        state.profileSuggestions,
      );
      state = state.copyWith(isLoading: false);
      return success;
    } catch (_) {
      state = state.copyWith(isLoading: false);
      return false;
    }
  }

  @override
  void dispose() {
    _simulatedVoiceTimer?.cancel();
    super.dispose();
  }
}

final onboardingProvider =
    StateNotifierProvider<OnboardingNotifier, OnboardingState>((ref) {
  final repo = ref.watch(onboardingRepositoryProvider);
  final tts = ref.watch(ttsServiceProvider);
  final stt = ref.watch(sttServiceProvider);
  return OnboardingNotifier(repo, tts, stt);
});
