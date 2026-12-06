class OnboardingAnswer {
  final String questionId;
  final String questionText;
  final String answerText;
  final DateTime submittedAt;
  final String submissionStatus;

  const OnboardingAnswer({
    required this.questionId,
    required this.questionText,
    required this.answerText,
    required this.submittedAt,
    this.submissionStatus = 'submitted',
  });
}
