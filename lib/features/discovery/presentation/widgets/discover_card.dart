import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:lukmi/core/theme/app_colors.dart';
import 'package:lukmi/features/discovery/models/discovery_profile.dart';

class DiscoverCard extends StatelessWidget {
  final DiscoveryProfile profile;
  final VoidCallback? onLikeToggle;
  final VoidCallback? onTap;

  const DiscoverCard({
    super.key,
    required this.profile,
    this.onLikeToggle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: AppColors.surface,
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // ============================================================
          // PROFILE IMAGE
          // ============================================================
          CachedNetworkImage(
            imageUrl: profile.profileImageUrl,
            fit: BoxFit.cover,
            placeholder: (context, url) => Container(color: AppColors.surface),
            errorWidget: (context, url, error) => Container(
              color: AppColors.surface,
              child: const Icon(Icons.person, color: AppColors.mutedText, size: 40),
            ),
          ),

          // ============================================================
          // DARK GRADIENT OVERLAY
          // ============================================================
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.20),
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.85),
                  ],
                  stops: const [0.0, 0.50, 1.0],
                ),
              ),
            ),
          ),

          // ============================================================
          // TAP GESTURE
          // ============================================================
          Positioned.fill(
            child: GestureDetector(
              onTap: onTap,
              behavior: HitTestBehavior.opaque,
            ),
          ),

          // ============================================================
          // TOP RIGHT LIKE/HEART BUTTON
          // ============================================================
          Positioned(
            top: 10,
            right: 10,
            child: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.40),
                shape: BoxShape.circle,
              ),
              child: InkWell(
                onTap: onLikeToggle,
                child: Icon(
                  profile.isFollowing ? Icons.favorite : Icons.favorite_border,
                  color: profile.isFollowing ? AppColors.pink : Colors.white,
                  size: 18,
                ),
              ),
            ),
          ),

          // ============================================================
          // BOTTOM CONTENT: NAME, AGE & MATCH PERCENTAGE BADGE
          // ============================================================
          Positioned(
            left: 12,
            right: 12,
            bottom: 12,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Text(
                    '${profile.name}, ${profile.age}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      shadows: [
                        Shadow(
                          color: Colors.black54,
                          blurRadius: 4,
                        ),
                      ],
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.pink.withValues(alpha: 0.85),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    '${profile.matchPercentage}%',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
