import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lukmi/core/theme/app_colors.dart';
import 'package:lukmi/features/home/presentation/providers/home_provider.dart';
import 'package:lukmi/features/home/presentation/widgets/featured_carousel.dart';
import 'package:lukmi/features/home/presentation/widgets/feed_post_card.dart';
import 'package:lukmi/features/home/presentation/widgets/home_bottom_nav.dart';
import 'package:lukmi/features/home/presentation/widgets/home_header.dart';
import 'package:lukmi/features/home/presentation/widgets/stories_rail.dart';
import 'package:lukmi/features/profile/presentation/providers/profile_provider.dart';

class HomeScreen extends ConsumerStatefulWidget {
  final bool showBottomNav;

  const HomeScreen({
    super.key,
    this.showBottomNav = true,
  });

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.position.pixels;
    if (currentScroll >= maxScroll * 0.8) {
      ref.read(homeProvider.notifier).loadMoreFeed();
    }
  }

  /// Scrolls the feed back to top and requests fresh feed data
  void _scrollToTopAndRefresh() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
    ref.read(homeProvider.notifier).loadAll();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<int>(homeTabReselectProvider, (previous, next) {
      if (next > 0) {
        _scrollToTopAndRefresh();
      }
    });

    final homeState = ref.watch(homeProvider);
    final notifier = ref.read(homeProvider.notifier);
    final profileState = ref.watch(profileProvider);

    return Scaffold(
      body: Stack(
        children: [
          RefreshIndicator(
            onRefresh: () => notifier.loadAll(),
            color: AppColors.pink,
            child: CustomScrollView(
              controller: _scrollController,
              slivers: [
                const SliverToBoxAdapter(
                  child: SafeArea(bottom: false, child: HomeHeader()),
                ),
                SliverToBoxAdapter(
                  child: StoriesRail(
                    stories: homeState.stories,
                    isLoading: homeState.storiesLoading,
                  ),
                ),
                SliverToBoxAdapter(
                  child: FeaturedCarousel(
                    profiles: homeState.discoveryProfiles,
                    isLoading: homeState.discoveryLoading,
                    onFollowToggle: (id) => notifier.toggleFollow(id),
                    username: profileState.user?.username ?? '',
                  ),
                ),
                if (homeState.feedLoading)
                  const SliverFillRemaining(
                    hasScrollBody: false,
                    child: Center(child: CircularProgressIndicator()),
                  )
                else
                  SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final item = homeState.feedItems[index];
                        return FeedPostCard(
                          item: item,
                          onLikeToggle: (id) => notifier.toggleLike(id),
                          onJoinEvent: (id) => notifier.joinEvent(id),
                        );
                      },
                      childCount: homeState.feedItems.length,
                    ),
                  ),
                const SliverToBoxAdapter(
                  child: SizedBox(height: 90),
                ),
              ],
            ),
          ),
          if (widget.showBottomNav)
            Align(
              alignment: Alignment.bottomCenter,
              child: HomeBottomNav(
                selectedIndex: 0,
                avatarUrl: profileState.user?.avatarUrl,
              ),
            ),
        ],
      ),
    );
  }
}
