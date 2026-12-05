import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lukmi/core/theme/app_colors.dart';
import 'package:lukmi/features/account/models/account_info.dart';
import 'package:lukmi/features/account/presentation/providers/account_provider.dart';

class IdentityVerificationScreen extends ConsumerWidget {
  const IdentityVerificationScreen({super.key});

  static Future<void> open(BuildContext context) {
    return Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const IdentityVerificationScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final accountState = ref.watch(accountProvider);
    final notifier = ref.read(accountProvider.notifier);
    final verif = accountState.verificationInfo;

    String statusText;
    Color statusColor;
    IconData statusIcon;

    switch (verif.status) {
      case VerificationStatus.notVerified:
        statusText = 'Not Verified';
        statusColor = AppColors.mutedText;
        statusIcon = Icons.cancel_outlined;
        break;
      case VerificationStatus.pending:
        statusText = 'Verification Pending';
        statusColor = Colors.orangeAccent;
        statusIcon = Icons.hourglass_top_rounded;
        break;
      case VerificationStatus.verified:
        statusText = 'Verified Creator';
        statusColor = AppColors.pink;
        statusIcon = Icons.verified_rounded;
        break;
    }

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
          'Identity Verification',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.primaryText,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white10),
                ),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 32,
                      backgroundColor: AppColors.background,
                      child: Icon(statusIcon, color: statusColor, size: 36),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      statusText,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: statusColor,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      verif.note ?? 'Verify your account to build trust and unlock creator tools.',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.mutedText,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              const Text(
                'Verification Benefits',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 12),

              _buildBenefitRow(
                icon: Icons.verified_rounded,
                title: 'Official Verified Badge',
                description: 'Show an official checkmark next to your display name.',
              ),
              const SizedBox(height: 12),
              _buildBenefitRow(
                icon: Icons.trending_up_rounded,
                title: 'Higher Search Priority',
                description: 'Rank higher in Lukmi creator discovery and recommendations.',
              ),
              const SizedBox(height: 12),
              _buildBenefitRow(
                icon: Icons.security_rounded,
                title: 'Impersonation Protection',
                description: 'Dedicated support to protect your brand and identity.',
              ),

              const Spacer(),

              if (verif.status == VerificationStatus.notVerified)
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () => notifier.requestVerification(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.pink,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      'Start Verification Process',
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBenefitRow({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Row(
      children: [
        Icon(icon, color: AppColors.pink, size: 22),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              Text(
                description,
                style: const TextStyle(
                  color: AppColors.mutedText,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
