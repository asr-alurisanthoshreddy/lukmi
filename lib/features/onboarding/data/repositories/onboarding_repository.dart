import '../../models/onboarding_answer.dart';
import '../../models/onboarding_profile_suggestion.dart';
import '../../models/onboarding_question.dart';
import '../../models/onboarding_session.dart';
import '../mock/onboarding_mock_data.dart';

abstract class OnboardingRepository {
  Future<OnboardingSession> getOrCreateSession(String userId);
  Future<void> saveSelectedLanguage(String userId, String language, String languageCode);
  Future<List<OnboardingQuestion>> getQuestions(String languageCode);
  Future<bool> submitAnswer(String userId, String questionId, String answerText);
  Future<List<String>> uploadProfilePhotos(String userId, List<String> localPhotoPaths);
  Future<List<OnboardingProfileSuggestion>> getProfileSuggestions(String userId);
  Future<bool> completeOnboarding(
      String userId, List<OnboardingProfileSuggestion> finalSelections);
}

class MockOnboardingRepository implements OnboardingRepository {
  final Map<String, OnboardingSession> _sessions = {};
  final Map<String, List<String>> _userPhotos = {};

  @override
  Future<OnboardingSession> getOrCreateSession(String userId) async {
    await Future.delayed(const Duration(milliseconds: 150));
    if (!_sessions.containsKey(userId)) {
      _sessions[userId] = OnboardingSession(
        sessionId: 'sess_${DateTime.now().millisecondsSinceEpoch}',
        userId: userId,
        selectedLanguage: 'English',
        selectedLanguageCode: 'en',
      );
    }
    return _sessions[userId]!;
  }

  @override
  Future<void> saveSelectedLanguage(
      String userId, String language, String languageCode) async {
    await Future.delayed(const Duration(milliseconds: 150));
    final sess = await getOrCreateSession(userId);
    _sessions[userId] = sess.copyWith(
      selectedLanguage: language,
      selectedLanguageCode: languageCode,
    );
  }

  @override
  Future<List<OnboardingQuestion>> getQuestions(String languageCode) async {
    await Future.delayed(const Duration(milliseconds: 150));
    return OnboardingMockData.getQuestions();
  }

  @override
  Future<bool> submitAnswer(
      String userId, String questionId, String answerText) async {
    await Future.delayed(const Duration(milliseconds: 250));
    final sess = await getOrCreateSession(userId);
    final questions = OnboardingMockData.getQuestions();

    final q = questions.firstWhere(
      (item) => item.id == questionId,
      orElse: () => questions[0],
    );

    final answer = OnboardingAnswer(
      questionId: questionId,
      questionText: q.questionText,
      answerText: answerText,
      submittedAt: DateTime.now(),
    );

    final updatedAnswers = [...sess.submittedAnswers, answer];
    final nextIndex = sess.currentQuestionIndex + 1;

    _sessions[userId] = sess.copyWith(
      submittedAnswers: updatedAnswers,
      currentQuestionIndex: nextIndex,
    );

    return true;
  }

  @override
  Future<List<String>> uploadProfilePhotos(
      String userId, List<String> localPhotoPaths) async {
    await Future.delayed(const Duration(milliseconds: 400));
    _userPhotos[userId] = localPhotoPaths;
    return localPhotoPaths;
  }

  @override
  Future<List<OnboardingProfileSuggestion>> getProfileSuggestions(
      String userId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return OnboardingMockData.getProfileSuggestions();
  }

  @override
  Future<bool> completeOnboarding(
      String userId, List<OnboardingProfileSuggestion> finalSelections) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final sess = await getOrCreateSession(userId);
    _sessions[userId] = sess.copyWith(isCompleted: true);
    return true;
  }
}
