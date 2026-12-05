import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lukmi/core/theme/app_colors.dart';
import 'package:lukmi/features/discovery/presentation/screens/discover_screen.dart';
import 'package:lukmi/features/notifications/presentation/providers/notification_provider.dart';
import 'package:lukmi/features/notifications/presentation/screens/notifications_screen.dart';

class HomeHeader extends ConsumerWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notificationState = ref.watch(notificationProvider);
    final unreadNotifCount = notificationState.unreadCount;

    return SizedBox(
      height: 64.0,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Icon(Icons.auto_awesome, color: AppColors.pink, size: 26),
            const SizedBox(width: 8),
            const Text(
              'lukmi',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w900,
                color: AppColors.primaryText,
                letterSpacing: -1.0,
              ),
            ),
            const Spacer(),

            // ==========================================================
            // SEARCH ICON BUTTON
            // ==========================================================
            IconButton(
              icon: const Icon(
                Icons.search,
                color: AppColors.primaryText,
                size: 26,
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const DiscoverScreen(),
                  ),
                );
              },
            ),

            const SizedBox(width: 4),

            // ==========================================================
            // NOTIFICATION BELL ICON WITH UNREAD BADGE
            // ==========================================================
            Stack(
              alignment: Alignment.center,
              children: [
                IconButton(
                  icon: const Icon(
                    Icons.notifications_none,
                    color: AppColors.primaryText,
                    size: 26,
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const NotificationsScreen(),
                      ),
                    );
                  },
                ),
                if (unreadNotifCount > 0)
                  Positioned(
                    right: 6,
                    top: 8,
                    child: Container(
                      padding: const EdgeInsets.all(3),
                      decoration: const BoxDecoration(
                        color: AppColors.pink,
                        shape: BoxShape.circle,
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 16,
                        minHeight: 16,
                      ),
                      child: Text(
                        unreadNotifCount > 9 ? '9+' : '$unreadNotifCount',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
