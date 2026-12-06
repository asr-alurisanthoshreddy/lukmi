import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lukmi/core/theme/app_colors.dart';
import 'package:lukmi/features/auth/presentation/providers/auth_provider.dart';
import 'package:lukmi/features/navigation/presentation/screens/main_navigation_screen.dart';
import 'package:lukmi/features/onboarding/presentation/providers/onboarding_provider.dart';

class FinalProfileReviewScreen extends ConsumerStatefulWidget {
  const FinalProfileReviewScreen({super.key});

  @override
  ConsumerState<FinalProfileReviewScreen> createState() =>
      _FinalProfileReviewScreenState();
}

class _FinalProfileReviewScreenState
    extends ConsumerState<FinalProfileReviewScreen> {
  void _showAddCustomDialog(String category) {
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: Text(
          'Add Custom $category',
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        content: TextField(
          controller: controller,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            hintText: 'Enter custom tag...',
            hintStyle: const TextStyle(color: AppColors.mutedText),
            filled: true,
            fillColor: AppColors.background,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: AppColors.mutedText)),
          ),
          ElevatedButton(
            onPressed: () {
              final text = controller.text.trim();
              if (text.isNotEmpty) {
                Navigator.pop(context);
                ref
                    .read(onboardingProvider.notifier)
                    .addCustomAttribute(category, text);
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.pink),
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  Future<void> _handleFinishProfile() async {
    final user = ref.read(authProvider).user;
    if (user == null) return;

    final onboardingNotifier = ref.read(onboardingProvider.notifier);
    final authNotifier = ref.read(authProvider.notifier);

    final success = await onboardingNotifier.finishOnboarding(user.id);

    if (success && mounted) {
      await authNotifier.setOnboardingCompleted(true);
      if (!mounted) return;

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (context) => const MainNavigationScreen(),
        ),
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final onboardingState = ref.watch(onboardingProvider);
    final suggestions = onboardingState.profileSuggestions;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Text(
          'Confirm Your Profile Attributes',
          style: TextStyle(
            fontSize: 16,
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
                'AI Profile Insights',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Based on your voice answers, we discovered these key profile attributes. Select or deselect tags to personalize your profile.',
                style: TextStyle(fontSize: 13, color: AppColors.mutedText, height: 1.4),
              ),

              const SizedBox(height: 20),

              Expanded(
                child: suggestions.isEmpty
                    ? const Center(
                        child: CircularProgressIndicator(color: AppColors.pink),
                      )
                    : ListView.builder(
                        itemCount: suggestions.length,
                        itemBuilder: (context, index) {
                          final category = suggestions[index];

                          return Container(
                            margin: const EdgeInsets.only(bottom: 20),
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: Colors.white10),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      category.category,
                                      style: const TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.add_circle_outline,
                                          size: 18, color: AppColors.pink),
                                      onPressed: () => _showAddCustomDialog(
                                          category.category),
                                      constraints: const BoxConstraints(),
                                      padding: EdgeInsets.zero,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                Wrap(
                                  spacing: 8,
                                  runSpacing: 8,
                                  children: category.suggestedOptions.map((opt) {
                                    final isSelected = category.selectedOptions
                                        .contains(opt);

                                    return FilterChip(
                                      label: Text(opt),
                                      selected: isSelected,
                                      onSelected: (_) {
                                        ref
                                            .read(onboardingProvider.notifier)
                                            .toggleProfileOption(
                                                category.category, opt);
                                      },
                                      selectedColor:
                                          AppColors.pink.withValues(alpha: 0.85),
                                      backgroundColor: AppColors.background,
                                      checkmarkColor: Colors.white,
                                      labelStyle: TextStyle(
                                        color: isSelected
                                            ? Colors.white
                                            : AppColors.mutedText,
                                        fontSize: 12,
                                        fontWeight: isSelected
                                            ? FontWeight.bold
                                            : FontWeight.normal,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        side: BorderSide(
                                          color: isSelected
                                              ? AppColors.pink
                                              : Colors.white10,
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
              ),

              const SizedBox(height: 12),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: onboardingState.isLoading
                      ? null
                      : _handleFinishProfile,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.pink,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 0,
                  ),
                  child: onboardingState.isLoading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text(
                          'Complete Onboarding & Enter Lukmi',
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
