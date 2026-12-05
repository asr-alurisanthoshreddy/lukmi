import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lukmi/core/theme/app_colors.dart';
import 'package:lukmi/features/account/presentation/screens/account_screen.dart';
import 'package:lukmi/features/activity/presentation/screens/your_activity_screen.dart';
import 'package:lukmi/features/home/models/home_feed_item.dart';
import 'package:lukmi/features/profile/presentation/providers/profile_provider.dart';
import 'package:lukmi/features/profile/presentation/screens/edit_profile_screen.dart';
import 'package:lukmi/features/profile/presentation/screens/profile_content_feed_screen.dart';
import 'package:lukmi/features/profile/presentation/widgets/connected_channels_bar.dart';
import 'package:lukmi/features/profile/presentation/widgets/share_profile_sheet.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  void _showProfileMenu(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        final user = ref.read(profileProvider).user;

        return Container(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 36,
                height: 4,
                margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  color: Colors.white24,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.person_outline_rounded, color: Colors.white),
                title: const Text('Account', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                trailing: const Icon(Icons.chevron_right, color: AppColors.mutedText),
                onTap: () {
                  Navigator.pop(context);
                  AccountScreen.open(context);
                },
              ),
              const Divider(color: Colors.white10, height: 1),
              ListTile(
                leading: const Icon(Icons.history_rounded, color: Colors.white),
                title: const Text('Your activity', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                trailing: const Icon(Icons.chevron_right, color: AppColors.mutedText),
                onTap: () {
                  Navigator.pop(context);
                  YourActivityScreen.open(context);
                },
              ),
              const Divider(color: Colors.white10, height: 1),
              ListTile(
                leading: const Icon(Icons.qr_code_2_rounded, color: Colors.white),
                title: const Text('QR code', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                trailing: const Icon(Icons.chevron_right, color: AppColors.mutedText),
                onTap: () {
                  Navigator.pop(context);
                  if (user != null) {
                    ShareProfileSheet.show(context, user);
                  }
                },
              ),
              const Divider(color: Colors.white10, height: 1),
              ListTile(
                leading: const Icon(Icons.settings_outlined, color: Colors.white),
                title: const Text('Settings and privacy', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                trailing: const Icon(Icons.chevron_right, color: AppColors.mutedText),
                onTap: () {
                  Navigator.pop(context);
                  AccountScreen.open(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileState = ref.watch(profileProvider);
    final profileNotifier = ref.read(profileProvider.notifier);
    final user = profileState.user;
    final List<HomeFeedItem> posts = user?.posts ?? [];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: Text(
          user != null ? user.name : 'Profile',
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppColors.primaryText,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_box_outlined, color: AppColors.primaryText),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.menu, color: AppColors.primaryText),
            onPressed: () => _showProfileMenu(context, ref),
          ),
        ],
      ),
      body: profileState.isLoading
          ? const Center(child: CircularProgressIndicator(color: AppColors.pink))
          : RefreshIndicator(
              onRefresh: () => profileNotifier.loadProfile(),
              color: AppColors.pink,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 12),

                      // ======================================================
                      // 1. AVATAR + STATS ROW
                      // ======================================================
                      Row(
                        children: [
                          // Avatar
                          Container(
                            padding: const EdgeInsets.all(3),
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: AppColors.primaryGradient,
                            ),
                            child: CircleAvatar(
                              radius: 40,
                              backgroundColor: AppColors.surface,
                              child: ClipOval(
                                child: CachedNetworkImage(
                                  imageUrl: user?.avatarUrl ?? '',
                                  width: 80,
                                  height: 80,
                                  fit: BoxFit.cover,
                                  placeholder: (context, url) => Container(
                                    color: AppColors.surface,
                                    child: const Center(
                                      child: CircularProgressIndicator(
                                        color: AppColors.pink,
                                        strokeWidth: 2,
                                      ),
                                    ),
                                  ),
                                  errorWidget: (context, url, error) => const Icon(
                                    Icons.person,
                                    size: 40,
                                    color: AppColors.mutedText,
                                  ),
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(width: 24),

                          // Stats
                          Expanded(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                _buildStatColumn('${user?.postsCount ?? 0}', 'Posts'),
                                _buildStatColumn('${user?.followersCount ?? 0}', 'Followers'),
                                _buildStatColumn('${user?.followingCount ?? 0}', 'Following'),
                              ],
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 14),

                      // ======================================================
                      // 2. DISPLAY NAME (NO USERNAME UNDERNEATH)
                      // ======================================================
                      Text(
                        user?.name ?? 'User',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryText,
                        ),
                      ),

                      const SizedBox(height: 12),

                      // ======================================================
                      // 3. CONNECTED APPS LOGOS ONLY (ABOVE BIO)
                      // ======================================================
                      if (user != null && user.connectedChannels.isNotEmpty) ...[
                        ConnectedChannelsBar(
                          channels: user.connectedChannels,
                        ),
                        const SizedBox(height: 12),
                      ],

                      // ======================================================
                      // 4. BIO
                      // ======================================================
                      if (user?.bio.isNotEmpty ?? false) ...[
                        Text(
                          user!.bio,
                          style: const TextStyle(
                            fontSize: 13,
                            color: Colors.white70,
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 12),
                      ],

                      // ======================================================
                      // 5. INTERESTS CHIPS
                      // ======================================================
                      if (user != null && user.interests.isNotEmpty) ...[
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: user.interests.map((interest) {
                            return Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.surface,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.08),
                                ),
                              ),
                              child: Text(
                                interest.name,
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 11,
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 16),
                      ],

                      // ======================================================
                      // 6. ACTION BUTTONS (EDIT PROFILE & SHARE PROFILE)
                      // ======================================================
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () => EditProfileScreen.open(context),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.surface,
                                foregroundColor: AppColors.primaryText,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  side: BorderSide(
                                    color: Colors.white.withValues(alpha: 0.1),
                                  ),
                                ),
                              ),
                              child: const Text('Edit Profile'),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                if (user != null) {
                                  ShareProfileSheet.show(context, user);
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.surface,
                                foregroundColor: AppColors.primaryText,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  side: BorderSide(
                                    color: Colors.white.withValues(alpha: 0.1),
                                  ),
                                ),
                              ),
                              child: const Text('Share Profile'),
                            ),
                          ),
                        ],
                      ),

                      const Divider(color: Colors.white10, height: 32),

                      // ======================================================
                      // 7. DIRECT PHOTOS GRID BOXES (NO TABS)
                      // ======================================================
                      if (posts.isNotEmpty)
                        GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: posts.length,
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            crossAxisSpacing: 4,
                            mainAxisSpacing: 4,
                          ),
                          itemBuilder: (context, index) {
                            final post = posts[index];
                            final mediaUrl = post.mediaUrl ?? '';

                            return GestureDetector(
                              onTap: () {
                                ProfileContentFeedScreen.open(
                                  context,
                                  posts: posts,
                                  initialIndex: index,
                                  title: 'Posts',
                                );
                              },
                              child: CachedNetworkImage(
                                imageUrl: mediaUrl,
                                fit: BoxFit.cover,
                                placeholder: (context, url) => Container(
                                  color: AppColors.surface,
                                ),
                                errorWidget: (context, url, error) => Container(
                                  color: AppColors.surface,
                                  child: const Icon(Icons.broken_image, color: AppColors.mutedText),
                                ),
                              ),
                            );
                          },
                        )
                      else
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 48),
                          child: Center(
                            child: Text(
                              'No posts yet',
                              style: TextStyle(
                                color: AppColors.mutedText,
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),

                      const SizedBox(height: 100),
                    ],
                  ),
                ),
              ),
            ),
    );
  }

  Widget _buildStatColumn(String value, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.primaryText,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: AppColors.mutedText,
          ),
        ),
      ],
    );
  }
}
