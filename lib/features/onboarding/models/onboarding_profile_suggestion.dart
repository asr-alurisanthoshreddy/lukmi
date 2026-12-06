class OnboardingProfileSuggestion {
  final String category;
  final List<String> suggestedOptions;
  final List<String> selectedOptions;

  const OnboardingProfileSuggestion({
    required this.category,
    required this.suggestedOptions,
    required this.selectedOptions,
  });

  OnboardingProfileSuggestion copyWith({
    List<String>? selectedOptions,
  }) {
    return OnboardingProfileSuggestion(
      category: category,
      suggestedOptions: suggestedOptions,
      selectedOptions: selectedOptions ?? this.selectedOptions,
    );
  }
}
