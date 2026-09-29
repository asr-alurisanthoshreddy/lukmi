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
    final isDiscoverSelected = selectedIndex == 1;
    final isMapSelected = selectedIndex == 2;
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
          height: 56.0,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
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
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      gradient: isHomeSelected ? AppColors.primaryGradient : null,
                      color: isHomeSelected ? null : Colors.transparent,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: isHomeSelected
                          ? [
                              BoxShadow(
                                color: AppColors.pink.withValues(alpha: 0.4),
                                blurRadius: 8,
                                offset: const Offset(0, 3),
                              )
                            ]
                          : [],
                    ),
                    child: Icon(
                      Icons.home,
                      color: isHomeSelected ? Colors.white : AppColors.mutedText,
                      size: 24,
                    ),
                  ),
                ),

                // ==========================================================
                // 2. DISCOVER / SEARCH TAB (INDEX 1)
                // ==========================================================
                GestureDetector(
                  onTap: () => onTabSelected?.call(1),
                  behavior: HitTestBehavior.opaque,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      gradient: isDiscoverSelected ? AppColors.primaryGradient : null,
                      color: isDiscoverSelected ? null : Colors.transparent,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: isDiscoverSelected
                          ? [
                              BoxShadow(
                                color: AppColors.pink.withValues(alpha: 0.4),
                                blurRadius: 8,
                                offset: const Offset(0, 3),
                              )
                            ]
                          : [],
                    ),
                    child: Icon(
                      Icons.search,
                      color: isDiscoverSelected ? Colors.white : AppColors.mutedText,
                      size: 24,
                    ),
                  ),
                ),

                // ==========================================================
                // 3. MAP TAB (VISUAL CENTER - INDEX 2)
                // ==========================================================
                GestureDetector(
                  onTap: () => onTabSelected?.call(2),
                  behavior: HitTestBehavior.opaque,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      gradient: isMapSelected ? AppColors.primaryGradient : null,
                      color: isMapSelected ? null : Colors.transparent,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: isMapSelected
                          ? [
                              BoxShadow(
                                color: AppColors.pink.withValues(alpha: 0.4),
                                blurRadius: 8,
                                offset: const Offset(0, 3),
                              )
                            ]
                          : [],
                    ),
                    child: Icon(
                      isMapSelected ? Icons.map : Icons.map_outlined,
                      color: isMapSelected ? Colors.white : AppColors.mutedText,
                      size: 24,
                    ),
                  ),
                ),

                // ==========================================================
                // 4. CHAT TAB (INDEX 3)
                // ==========================================================
                GestureDetector(
                  onTap: () => onTabSelected?.call(3),
                  behavior: HitTestBehavior.opaque,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      gradient: isChatSelected ? AppColors.primaryGradient : null,
                      color: isChatSelected ? null : Colors.transparent,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: isChatSelected
                          ? [
                              BoxShadow(
                                color: AppColors.pink.withValues(alpha: 0.4),
                                blurRadius: 8,
                                offset: const Offset(0, 3),
                              )
                            ]
                          : [],
                    ),
                    child: Icon(
                      isChatSelected ? Icons.chat_bubble : Icons.chat_bubble_outline,
                      color: isChatSelected ? Colors.white : AppColors.mutedText,
                      size: 24,
                    ),
                  ),
                ),

                // ==========================================================
                // 5. PROFILE TAB (INDEX 4)
                // ==========================================================
                GestureDetector(
                  onTap: () => onTabSelected?.call(4),
                  behavior: HitTestBehavior.opaque,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.all(2), // 2px ring spacing
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isProfileSelected ? AppColors.pink : Colors.transparent,
                        width: 2, // 2px accent ring when selected
                      ),
                    ),
                    child: ClipOval(
                      child: Container(
                        width: 28,
                        height: 28,
                        color: AppColors.surface,
                        child: avatarUrl != null && avatarUrl!.isNotEmpty
                            ? CachedNetworkImage(
                                imageUrl: avatarUrl!,
                                width: 28,
                                height: 28,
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
