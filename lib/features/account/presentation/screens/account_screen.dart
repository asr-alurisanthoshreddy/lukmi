import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lukmi/core/theme/app_colors.dart';
import 'package:lukmi/features/account/presentation/screens/contact_sync_screen.dart';
import 'package:lukmi/features/account/presentation/screens/export_information_screen.dart';
import 'package:lukmi/features/account/presentation/screens/identity_verification_screen.dart';
import 'package:lukmi/features/account/presentation/screens/password_security_screen.dart';
import 'package:lukmi/features/profile/presentation/providers/profile_provider.dart';
import 'package:lukmi/features/profile/presentation/screens/channel_picker_screen.dart';

class AccountScreen extends ConsumerWidget {
  const AccountScreen({super.key});

  static Future<void> open(BuildContext context) {
    return Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AccountScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileState = ref.watch(profileProvider);
    final user = profileState.user;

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
          'Account',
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
            // ============================================================
            // 1. PROFILE INFORMATION HEADER
            // ============================================================
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white10),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: AppColors.background,
                    backgroundImage: CachedNetworkImageProvider(
                      user?.avatarUrl ?? '',
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          user?.name ?? 'Account User',
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          user != null ? '@${user.username}' : '',
                          style: const TextStyle(
                            fontSize: 13,
                            color: AppColors.pink,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // ============================================================
            // 2. ACCOUNT SETTINGS OPTIONS
            // ============================================================
            const Text(
              'ACCOUNT SETTINGS',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: AppColors.mutedText,
                letterSpacing: 1.0,
              ),
            ),
            const SizedBox(height: 10),

            _buildSettingsTile(
              icon: Icons.security_rounded,
              title: 'Password and security',
              subtitle: 'Change password, 2FA, active sessions',
              onTap: () => PasswordAndSecurityScreen.open(context),
            ),
            const Divider(color: Colors.white10, height: 1),

            _buildSettingsTile(
              icon: Icons.link_rounded,
              title: 'Connected apps',
              subtitle: '${user?.connectedChannels.length ?? 0} social accounts linked',
              onTap: () => ChannelPickerScreen.open(context),
            ),
            const Divider(color: Colors.white10, height: 1),

            _buildSettingsTile(
              icon: Icons.contacts_outlined,
              title: 'Contact sync',
              subtitle: 'Manage phone contacts synchronization',
              onTap: () => ContactSyncScreen.open(context),
            ),
            const Divider(color: Colors.white10, height: 1),

            _buildSettingsTile(
              icon: Icons.verified_user_outlined,
              title: 'Identity verification',
              subtitle: 'Get verified badge & creator tools',
              onTap: () => IdentityVerificationScreen.open(context),
            ),
            const Divider(color: Colors.white10, height: 1),

            _buildSettingsTile(
              icon: Icons.download_outlined,
              title: 'Export your information',
              subtitle: 'Download a copy of your account data',
              onTap: () => ExportInformationScreen.open(context),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsTile({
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
