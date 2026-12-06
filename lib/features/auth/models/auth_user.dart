class AuthUser {
  final String id;
  final String name;
  final String username;
  final String email;
  final String avatarUrl;
  final bool isAuthenticated;
  final bool isOnboardingCompleted;
  final String? selectedLanguage;
  final String? selectedLanguageCode;

  const AuthUser({
    required this.id,
    required this.name,
    required this.username,
    required this.email,
    required this.avatarUrl,
    this.isAuthenticated = true,
    this.isOnboardingCompleted = false,
    this.selectedLanguage,
    this.selectedLanguageCode,
  });

  factory AuthUser.fromJson(Map<String, dynamic> json) {
    return AuthUser(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      username: json['username'] ?? '',
      email: json['email'] ?? '',
      avatarUrl: json['avatar_url'] ?? '',
      isAuthenticated: json['is_authenticated'] ?? true,
      isOnboardingCompleted: json['is_onboarding_completed'] ?? false,
      selectedLanguage: json['selected_language'],
      selectedLanguageCode: json['selected_language_code'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'username': username,
      'email': email,
      'avatar_url': avatarUrl,
      'is_authenticated': isAuthenticated,
      'is_onboarding_completed': isOnboardingCompleted,
      'selected_language': selectedLanguage,
      'selected_language_code': selectedLanguageCode,
    };
  }

  AuthUser copyWith({
    String? id,
    String? name,
    String? username,
    String? email,
    String? avatarUrl,
    bool? isAuthenticated,
    bool? isOnboardingCompleted,
    String? selectedLanguage,
    String? selectedLanguageCode,
  }) {
    return AuthUser(
      id: id ?? this.id,
      name: name ?? this.name,
      username: username ?? this.username,
      email: email ?? this.email,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      isOnboardingCompleted:
          isOnboardingCompleted ?? this.isOnboardingCompleted,
      selectedLanguage: selectedLanguage ?? this.selectedLanguage,
      selectedLanguageCode:
          selectedLanguageCode ?? this.selectedLanguageCode,
    );
  }
}
