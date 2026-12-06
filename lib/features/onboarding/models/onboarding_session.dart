import 'onboarding_answer.dart';

class OnboardingSession {
  final String sessionId;
  final String userId;
  final String selectedLanguage;
  final String selectedLanguageCode;
  final int currentQuestionIndex;
  final List<OnboardingAnswer> submittedAnswers;
  final bool isCompleted;

  const OnboardingSession({
    required this.sessionId,
    required this.userId,
    required this.selectedLanguage,
    required this.selectedLanguageCode,
    this.currentQuestionIndex = 0,
    this.submittedAnswers = const [],
    this.isCompleted = false,
  });

  OnboardingSession copyWith({
    String? selectedLanguage,
    String? selectedLanguageCode,
    int? currentQuestionIndex,
    List<OnboardingAnswer>? submittedAnswers,
    bool? isCompleted,
  }) {
    return OnboardingSession(
      sessionId: sessionId,
      userId: userId,
      selectedLanguage: selectedLanguage ?? this.selectedLanguage,
      selectedLanguageCode: selectedLanguageCode ?? this.selectedLanguageCode,
      currentQuestionIndex: currentQuestionIndex ?? this.currentQuestionIndex,
      submittedAnswers: submittedAnswers ?? this.submittedAnswers,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
