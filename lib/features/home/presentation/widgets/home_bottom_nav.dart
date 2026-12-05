import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class HomeBottomNav extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int>? onTabSelected;
  final String? avatarUrl;

  const HomeBottomNav({
    super.key,
    this.selectedIndex = 0,
    this.onTabSelected,
    this.avatarUrl,
  });

  @override
  Widget build(BuildContext context) {
    final isHomeSelected = selectedIndex == 0;
    final isMapSelected = selectedIndex == 1;
    final isEventsSelected = selectedIndex == 2;
    final isChatSelected = selectedIndex == 3;
    final isProfileSelected = selectedIndex == 4;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.background.withValues(alpha: 0.95),
        border: Border(top: BorderSide(color: Colors.white.withValues(alpha: 0.05))),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 60.0,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // ==========================================================
                // 1. HOME TAB (INDEX 0)
                // ==========================================================
                GestureDetector(
                  onTap: () => onTabSelected?.call(0),
                  behavior: HitTestBehavior.opaque,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Icon(
                      isHomeSelected ? Icons.home : Icons.home_outlined,
                      color: isHomeSelected ? Colors.white : AppColors.mutedText,
                      size: isHomeSelected ? 28 : 26,
                    ),
                  ),
                ),

                // ==========================================================
                // 2. MAP TAB (GOOGLE MAPS LOCATION PIN - INDEX 1)
                // ==========================================================
                GestureDetector(
                  onTap: () => onTabSelected?.call(1),
                  behavior: HitTestBehavior.opaque,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Icon(
                      isMapSelected ? Icons.location_on_rounded : Icons.location_on_outlined,
                      color: isMapSelected ? Colors.white : AppColors.mutedText,
                      size: isMapSelected ? 28 : 26,
                    ),
                  ),
                ),

                // ==========================================================
                // 3. EVENTS TAB (CALENDAR / EVENTS - INDEX 2)
                // ==========================================================
                GestureDetector(
                  onTap: () => onTabSelected?.call(2),
                  behavior: HitTestBehavior.opaque,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Icon(
                      isEventsSelected ? Icons.event_rounded : Icons.event_outlined,
                      color: isEventsSelected ? Colors.white : AppColors.mutedText,
                      size: isEventsSelected ? 28 : 26,
                    ),
                  ),
                ),

                // ==========================================================
                // 4. CHAT TAB (SNAPCHAT-INSPIRED CHAT BUBBLE - INDEX 3)
                // ==========================================================
                GestureDetector(
                  onTap: () => onTabSelected?.call(3),
                  behavior: HitTestBehavior.opaque,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Icon(
                      isChatSelected ? Icons.chat_bubble_rounded : Icons.chat_bubble_outline_rounded,
                      color: isChatSelected ? Colors.white : AppColors.mutedText,
                      size: isChatSelected ? 28 : 26,
                    ),
                  ),
                ),

                // ==========================================================
                // 5. PROFILE TAB (CIRCULAR AVATAR - INDEX 4)
                // ==========================================================
                GestureDetector(
                  onTap: () => onTabSelected?.call(4),
                  behavior: HitTestBehavior.opaque,
                  child: Container(
                    padding: const EdgeInsets.all(2), // 2px ring spacing
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isProfileSelected ? Colors.white : Colors.transparent,
                        width: 2, // 2px white highlight ring when selected
                      ),
                    ),
                    child: ClipOval(
                      child: Container(
                        width: 30,
                        height: 30,
                        color: AppColors.surface,
                        child: avatarUrl != null && avatarUrl!.isNotEmpty
                            ? CachedNetworkImage(
                                imageUrl: avatarUrl!,
                                width: 30,
                                height: 30,
                                fit: BoxFit.cover,
                                placeholder: (context, url) => Container(
                                  color: AppColors.surface,
                                  child: const Icon(
                                    Icons.person,
                                    size: 18,
                                    color: AppColors.mutedText,
                                  ),
                                ),
                                errorWidget: (context, url, error) => Container(
                                  color: AppColors.surface,
                                  child: const Icon(
                                    Icons.person,
                                    size: 18,
                                    color: AppColors.mutedText,
                                  ),
                                ),
                              )
                            : const Icon(
                                Icons.person,
                                size: 18,
                                color: AppColors.mutedText,
                              ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
