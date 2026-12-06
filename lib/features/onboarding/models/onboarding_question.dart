class OnboardingQuestion {
  final String id;
  final String questionText;
  final Map<String, String> localizedTexts;
  final int order;
  final String category;
  final bool required;

  const OnboardingQuestion({
    required this.id,
    required this.questionText,
    required this.localizedTexts,
    required this.order,
    this.category = 'General',
    this.required = true,
  });

  String getLocalizedText(String langCode) {
    return localizedTexts[langCode] ?? localizedTexts['en'] ?? questionText;
  }
}
