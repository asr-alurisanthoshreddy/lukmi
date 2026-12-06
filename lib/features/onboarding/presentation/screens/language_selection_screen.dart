import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lukmi/core/theme/app_colors.dart';
import 'package:lukmi/features/auth/presentation/providers/auth_provider.dart';
import 'package:lukmi/features/onboarding/data/mock/onboarding_mock_data.dart';
import 'package:lukmi/features/onboarding/presentation/providers/onboarding_provider.dart';
import 'package:lukmi/features/onboarding/presentation/screens/voice_onboarding_screen.dart';

class LanguageSelectionScreen extends ConsumerStatefulWidget {
  const LanguageSelectionScreen({super.key});

  @override
  ConsumerState<LanguageSelectionScreen> createState() =>
      _LanguageSelectionScreenState();
}

class _LanguageSelectionScreenState
    extends ConsumerState<LanguageSelectionScreen> {
  final TextEditingController _searchController = TextEditingController();
  late List<Map<String, String>> _allLanguages;
  late List<Map<String, String>> _filteredLanguages;
  String _selectedCode = 'en';
  String _selectedName = 'English';

  @override
  void initState() {
    super.initState();
    _allLanguages = OnboardingMockData.getSupportedLanguages();
    _filteredLanguages = List.from(_allLanguages);
  }

  void _filterLanguages(String query) {
    final q = query.trim().toLowerCase();
    setState(() {
      if (q.isEmpty) {
        _filteredLanguages = List.from(_allLanguages);
      } else {
        _filteredLanguages = _allLanguages.where((lang) {
          final name = lang['name']!.toLowerCase();
          final nativeName = lang['nativeName']!.toLowerCase();
          return name.contains(q) || nativeName.contains(q);
        }).toList();
      }
    });
  }

  void _onContinue() {
    final user = ref.read(authProvider).user;
    if (user != null) {
      ref.read(onboardingProvider.notifier).selectLanguage(
            user.id,
            _selectedName,
            _selectedCode,
          );
      ref.read(authProvider.notifier).updateUserLanguage(
            _selectedName,
            _selectedCode,
          );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const VoiceOnboardingScreen(),
        ),
      );
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Text(
          'Select Language',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.primaryText,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Choose Your Preferred Language',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'This language will be used to read onboarding questions aloud and process your voice answers.',
                style: TextStyle(fontSize: 13, color: AppColors.mutedText, height: 1.4),
              ),

              const SizedBox(height: 20),

              // Search bar
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.white10),
                ),
                child: TextField(
                  controller: _searchController,
                  onChanged: _filterLanguages,
                  style: const TextStyle(color: Colors.white, fontSize: 14),
                  decoration: const InputDecoration(
                    icon: Icon(Icons.search, color: AppColors.mutedText, size: 20),
                    hintText: 'Search language...',
                    hintStyle: TextStyle(color: AppColors.mutedText, fontSize: 14),
                    border: InputBorder.none,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              Expanded(
                child: _filteredLanguages.isEmpty
                    ? const Center(
                        child: Text(
                          'No matching language found',
                          style: TextStyle(color: AppColors.mutedText),
                        ),
                      )
                    : ListView.separated(
                        itemCount: _filteredLanguages.length,
                        separatorBuilder: (context, index) =>
                            const Divider(color: Colors.white10, height: 1),
                        itemBuilder: (context, index) {
                          final lang = _filteredLanguages[index];
                          final isSelected = _selectedCode == lang['code'];

                          return ListTile(
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 2,
                            ),
                            title: Text(
                              lang['name']!,
                              style: TextStyle(
                                color: isSelected ? AppColors.pink : Colors.white,
                                fontWeight: isSelected
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                                fontSize: 15,
                              ),
                            ),
                            subtitle: Text(
                              lang['nativeName']!,
                              style: const TextStyle(
                                color: AppColors.mutedText,
                                fontSize: 12,
                              ),
                            ),
                            trailing: isSelected
                                ? const Icon(
                                    Icons.check_circle_rounded,
                                    color: AppColors.pink,
                                    size: 22,
                                  )
                                : null,
                            onTap: () {
                              setState(() {
                                _selectedCode = lang['code']!;
                                _selectedName = lang['name']!;
                              });
                            },
                          );
                        },
                      ),
              ),

              const SizedBox(height: 12),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _onContinue,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.pink,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Continue to Voice Onboarding',
                    style: TextStyle(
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
