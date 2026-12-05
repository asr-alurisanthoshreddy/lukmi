import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lukmi/core/theme/app_colors.dart';
import 'package:lukmi/features/account/presentation/providers/account_provider.dart';

class PasswordAndSecurityScreen extends ConsumerWidget {
  const PasswordAndSecurityScreen({super.key});

  static Future<void> open(BuildContext context) {
    return Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const PasswordAndSecurityScreen(),
      ),
    );
  }

  void _showSecurityDetailSheet(
    BuildContext context, {
    required String title,
    required String description,
    required IconData icon,
  }) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(24.0),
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
              CircleAvatar(
                radius: 28,
                backgroundColor: AppColors.background,
                child: Icon(icon, color: AppColors.pink, size: 28),
              ),
              const SizedBox(height: 16),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                description,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 13,
                  color: AppColors.mutedText,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.pink,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('Done'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final accountState = ref.watch(accountProvider);
    final sec = accountState.securityStatus;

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
          'Password and Security',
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
            _buildSecurityRow(
              icon: Icons.lock_outline_rounded,
              title: 'Change password',
              subtitle: 'Last updated 3 months ago',
              onTap: () => _showSecurityDetailSheet(
                context,
                title: 'Change Password',
                description:
                    'To change your password, a verification link will be sent to your registered email address.',
                icon: Icons.lock_outline_rounded,
              ),
            ),
            const Divider(color: Colors.white10, height: 1),
            _buildSecurityRow(
              icon: Icons.phonelink_lock_rounded,
              title: 'Two-factor authentication (2FA)',
              subtitle: sec.is2faEnabled ? 'Enabled' : 'Off',
              onTap: () => _showSecurityDetailSheet(
                context,
                title: 'Two-factor Authentication',
                description:
                    'Protect your Lukmi account with an authentication app or SMS security codes.',
                icon: Icons.phonelink_lock_rounded,
              ),
            ),
            const Divider(color: Colors.white10, height: 1),
            _buildSecurityRow(
              icon: Icons.devices_rounded,
              title: "Where you're logged in",
              subtitle: '${sec.activeSessionsCount} active sessions',
              onTap: () => _showSecurityDetailSheet(
                context,
                title: "Where You're Logged In",
                description:
                    'Currently logged in on Android SDK gphone64 and Web Client (San Francisco, CA).',
                icon: Icons.devices_rounded,
              ),
            ),
            const Divider(color: Colors.white10, height: 1),
            _buildSecurityRow(
              icon: Icons.verified_outlined,
              title: 'Security check',
              subtitle: sec.securityCheckStatus,
              onTap: () => _showSecurityDetailSheet(
                context,
                title: 'Security Check',
                description:
                    'All security checks passed. Your account recovery info and password strength are optimal.',
                icon: Icons.verified_outlined,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSecurityRow({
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
