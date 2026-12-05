import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lukmi/core/theme/app_colors.dart';
import 'package:lukmi/features/account/presentation/providers/account_provider.dart';

class ContactSyncScreen extends ConsumerWidget {
  const ContactSyncScreen({super.key});

  static Future<void> open(BuildContext context) {
    return Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ContactSyncScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final accountState = ref.watch(accountProvider);
    final notifier = ref.read(accountProvider.notifier);
    final sync = accountState.contactSyncStatus;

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
          'Contact Sync',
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
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.white10),
                ),
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 24,
                      backgroundColor: AppColors.background,
                      child: Icon(Icons.contacts_outlined, color: AppColors.pink),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Connect Contacts',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            sync.isSyncEnabled
                                ? 'Syncing active (${sync.syncedContactsCount} contacts found)'
                                : 'Contact sync is currently disabled',
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.mutedText,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Switch(
                      value: sync.isSyncEnabled,
                      activeColor: AppColors.pink,
                      onChanged: (val) => notifier.toggleContactSync(val),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              const Text(
                'How Contact Sync Works',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'To help you connect with friends and creators on Lukmi, your phone contacts can be periodically synced with our server. Your contact info is encrypted and never shared without permission.',
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.mutedText,
                  height: 1.5,
                ),
              ),

              const Spacer(),

              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton.icon(
                  onPressed: () => notifier.toggleContactSync(!sync.isSyncEnabled),
                  icon: Icon(
                    sync.isSyncEnabled ? Icons.sync_disabled : Icons.sync,
                    size: 20,
                  ),
                  label: Text(
                    sync.isSyncEnabled ? 'Disable Contact Sync' : 'Sync Contacts Now',
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        sync.isSyncEnabled ? Colors.white12 : AppColors.pink,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 0,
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
}
