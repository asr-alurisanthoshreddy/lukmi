import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lukmi/core/theme/app_colors.dart';
import 'package:lukmi/features/activity/presentation/providers/activity_provider.dart';
import 'package:lukmi/features/profile/presentation/screens/profile_content_feed_screen.dart';

class SavedScreen extends ConsumerWidget {
  const SavedScreen({super.key});

  static Future<void> open(BuildContext context) {
    return Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const SavedScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activityState = ref.watch(activityProvider);
    final savedPosts = activityState.savedPosts;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.primaryText),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Saved',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.primaryText,
          ),
        ),
      ),
      body: activityState.isLoading
          ? const Center(child: CircularProgressIndicator(color: AppColors.pink))
          : savedPosts.isEmpty
              ? const Center(
                  child: Text(
                    'No saved posts yet',
                    style: TextStyle(color: AppColors.mutedText),
                  ),
                )
              : GridView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: savedPosts.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 4,
                    mainAxisSpacing: 4,
                  ),
                  itemBuilder: (context, index) {
                    final post = savedPosts[index];
                    return GestureDetector(
                      onTap: () {
                        ProfileContentFeedScreen.open(
                          context,
                          posts: savedPosts,
                          initialIndex: index,
                          title: 'Saved Posts',
                        );
                      },
                      child: CachedNetworkImage(
                        imageUrl: post.mediaUrl ?? '',
                        fit: BoxFit.cover,
                        placeholder: (context, url) => Container(
                          color: AppColors.surface,
                        ),
                        errorWidget: (context, url, error) => Container(
                          color: AppColors.surface,
                          child: const Icon(Icons.broken_image,
                              color: AppColors.mutedText),
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}
