import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lukmi/core/theme/app_colors.dart';
import 'package:lukmi/features/activity/presentation/screens/archive_screen.dart';
import 'package:lukmi/features/activity/presentation/screens/comments_screen.dart';
import 'package:lukmi/features/activity/presentation/screens/likes_screen.dart';
import 'package:lukmi/features/activity/presentation/screens/saved_screen.dart';

class YourActivityScreen extends ConsumerWidget {
  const YourActivityScreen({super.key});

  static Future<void> open(BuildContext context) {
    return Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const YourActivityScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
          'Your activity',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.primaryText,
          ),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
          children: [
            _buildActivityTile(
              icon: Icons.favorite_outline_rounded,
              title: 'Likes',
              subtitle: 'Review posts and content you have liked',
              onTap: () => LikesScreen.open(context),
            ),
            const Divider(color: Colors.white10, height: 1),

            _buildActivityTile(
              icon: Icons.chat_bubble_outline_rounded,
              title: 'Comments',
              subtitle: 'Check your comments across posts',
              onTap: () => CommentsScreen.open(context),
            ),
            const Divider(color: Colors.white10, height: 1),

            _buildActivityTile(
              icon: Icons.bookmark_outline_rounded,
              title: 'Saved',
              subtitle: 'View your saved collections and posts',
              onTap: () => SavedScreen.open(context),
            ),
            const Divider(color: Colors.white10, height: 1),

            _buildActivityTile(
              icon: Icons.archive_outlined,
              title: 'Archive',
              subtitle: 'Access your archived posts and stories',
              onTap: () => ArchiveScreen.open(context),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActivityTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      leading: CircleAvatar(
        radius: 20,
        backgroundColor: AppColors.surface,
        child: Icon(icon, color: AppColors.pink, size: 20),
      ),
      title: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(
          color: AppColors.mutedText,
          fontSize: 12,
        ),
      ),
      trailing: const Icon(
        Icons.chevron_right,
        color: AppColors.mutedText,
      ),
      onTap: onTap,
    );
  }
}
