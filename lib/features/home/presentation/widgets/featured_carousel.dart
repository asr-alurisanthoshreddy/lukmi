import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../discovery/models/discovery_profile.dart';
import 'featured_profile_card.dart';

class FeaturedCarousel extends StatefulWidget {
  final List<DiscoveryProfile> profiles;
  final String username;
  final bool isLoading;
  final ValueChanged<String> onFollowToggle;
  final ValueChanged<DiscoveryProfile>? onProfileTap;

  const FeaturedCarousel({
    super.key,
    required this.profiles,
    required this.username,
    required this.onFollowToggle,
    this.onProfileTap,
    this.isLoading = false,
  });

  @override
  State<FeaturedCarousel> createState() => _FeaturedCarouselState();
}

class _FeaturedCarouselState extends State<FeaturedCarousel> with SingleTickerProviderStateMixin {
  late final PageController _pageController;
  late final AnimationController _animationController;
  late final Animation<double> _slideAnimation;

  bool _showGuidance = false;

  @override
  void initState() {
    super.initState();

    _pageController = PageController(
      viewportFraction: 1.0,
    );

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: false);

    _slideAnimation = Tween<double>(begin: 40.0, end: -40.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ),
    );

    _checkGuidanceCount();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _checkGuidanceCount() async {
    final prefs = await SharedPreferences.getInstance();
    final key = 'featured_carousel_swipe_guidance_${widget.username}';
    final currentCount = prefs.getInt(key) ?? 0;

    if (currentCount < 10) {
      if (mounted) {
        setState(() {
          _showGuidance = true;
        });
      }
      await prefs.setInt(key, currentCount + 1);
    }
  }

  void _handlePageChanged(int index) {
    if (_showGuidance) {
      setState(() {
        _showGuidance = false;
      });
      _animationController.stop();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.isLoading) {
      return _buildLoadingCard();
    }

    if (widget.profiles.isEmpty) {
      return _buildEmptyState();
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Stack(
        alignment: Alignment.center,
        children: [
          AspectRatio(
            aspectRatio: 4 / 5,
            child: PageView.builder(
              controller: _pageController,
              itemCount: widget.profiles.length,
              onPageChanged: _handlePageChanged,
              physics: const PageScrollPhysics(),
              itemBuilder: (context, index) {
                final profile = widget.profiles[index];

                return FeaturedProfileCard(
                  profile: profile,
                  onFollowToggle: widget.onFollowToggle,
                  onTap: widget.onProfileTap == null
                      ? null
                      : () => widget.onProfileTap!(profile),
                );
              },
            ),
          ),
          if (_showGuidance)
            IgnorePointer(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.7),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AnimatedBuilder(
                          animation: _slideAnimation,
                          builder: (context, child) {
                            return Transform.translate(
                              offset: Offset(_slideAnimation.value, 0),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: const [
                                  Icon(Icons.arrow_back, color: Colors.white, size: 24),
                                  SizedBox(width: 8),
                                  Icon(Icons.back_hand, color: Colors.white, size: 24),
                                ],
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Swipe left to explore',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildLoadingCard() {
    return AspectRatio(
      aspectRatio: 4 / 5,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.06),
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Center(
          child: CircularProgressIndicator(),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return AspectRatio(
      aspectRatio: 4 / 5,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.06),
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Center(
          child: Text(
            'No profiles available',
            style: TextStyle(
              color: Colors.white54,
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }
}
