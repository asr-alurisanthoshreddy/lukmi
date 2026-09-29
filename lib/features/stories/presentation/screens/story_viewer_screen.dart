import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../home/presentation/providers/home_provider.dart';
import '../../models/story_item.dart';
import '../../models/story_preview.dart';

class StoryViewerScreen extends ConsumerStatefulWidget {
  final List<StoryPreview> stories;
  final int initialUserIndex;

  const StoryViewerScreen({
    super.key,
    required this.stories,
    required this.initialUserIndex,
  });

  @override
  ConsumerState<StoryViewerScreen> createState() => _StoryViewerScreenState();
}

class _StoryViewerScreenState extends ConsumerState<StoryViewerScreen>
    with SingleTickerProviderStateMixin {
  late int _currentUserIndex;
  late int _currentStoryIndex;
  late final AnimationController _animationController;

  StoryPreview get _currentUser => widget.stories[_currentUserIndex];

  StoryItem get _currentStoryItem {
    final items = _currentUser.items;
    if (_currentStoryIndex < 0 || _currentStoryIndex >= items.length) {
      return items.isNotEmpty
          ? items.first
          : StoryItem(
              id: '',
              mediaUrl: '',
              createdAt: DateTime.now(),
            );
    }
    return items[_currentStoryIndex];
  }

  @override
  void initState() {
    super.initState();

    _currentUserIndex = (widget.initialUserIndex >= 0 &&
            widget.initialUserIndex < widget.stories.length)
        ? widget.initialUserIndex
        : 0;

    _currentStoryIndex = _currentUser.firstUnseenIndex;

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    );

    _markCurrentItemSeen();
    _startTimer();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _markCurrentItemSeen() {
    if (_currentUser.items.isNotEmpty) {
      final userId = _currentUser.userId;
      final storyItemId = _currentStoryItem.id;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          ref.read(homeProvider.notifier).markStoryItemSeen(
                userId: userId,
                storyItemId: storyItemId,
              );
        }
      });
    }
  }

  void _startTimer() {
    _animationController.stop();
    _animationController.reset();
    _animationController.forward().then((_) {
      if (mounted) {
        _onStoryItemCompleted();
      }
    });
  }

  void _onStoryItemCompleted() {
    // 1. Advance to next story item in the current user's deck
    if (_currentStoryIndex + 1 < _currentUser.items.length) {
      setState(() {
        _currentStoryIndex++;
      });
      _markCurrentItemSeen();
      _startTimer();
      return;
    }

    // 2. Current user's stories are finished. Find next user with unseen stories
    int? nextUnseenIndex;
    for (int i = _currentUserIndex + 1; i < widget.stories.length; i++) {
      if (widget.stories[i].hasUnseenStory) {
        nextUnseenIndex = i;
        break;
      }
    }

    if (nextUnseenIndex != null) {
      setState(() {
        _currentUserIndex = nextUnseenIndex!;
        _currentStoryIndex = widget.stories[nextUnseenIndex].firstUnseenIndex;
      });
      _markCurrentItemSeen();
      _startTimer();
    } else {
      // All unseen stories finished -> Close story viewer and return Home
      _closeStory();
    }
  }

  void _goToPreviousStoryItem() {
    if (_currentStoryIndex > 0) {
      setState(() {
        _currentStoryIndex--;
      });
      _startTimer();
    } else if (_currentUserIndex > 0) {
      setState(() {
        _currentUserIndex--;
        _currentStoryIndex = widget.stories[_currentUserIndex].items.length - 1;
      });
      _startTimer();
    }
  }

  void _closeStory() {
    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  String _formatTimeAgo(DateTime createdAt) {
    final now = DateTime.now();
    final difference = now.difference(createdAt);

    if (difference.isNegative || difference.inSeconds < 60) {
      return 'Just now';
    }
    if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    }
    if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    }
    if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    }
    if (difference.inDays < 30) {
      return '${difference.inDays ~/ 7}w ago';
    }
    if (difference.inDays < 365) {
      return '${difference.inDays ~/ 30}mo ago';
    }
    return '${difference.inDays ~/ 365}y ago';
  }

  @override
  Widget build(BuildContext context) {
    final mediaUrl = _currentStoryItem.mediaUrl;

    return Scaffold(
      backgroundColor: Colors.black,
      body: GestureDetector(
        onLongPressStart: (_) => _animationController.stop(),
        onLongPressEnd: (_) => _animationController.forward(),
        onLongPressCancel: () => _animationController.forward(),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // ============================================================
            // FULL SCREEN STORY IMAGE
            // ============================================================
            Positioned.fill(
              child: mediaUrl.isNotEmpty
                  ? CachedNetworkImage(
                      imageUrl: mediaUrl,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: double.infinity,
                      placeholder: (context, url) => const ColoredBox(
                        color: Colors.black,
                        child: Center(
                          child: CircularProgressIndicator(color: AppColors.pink),
                        ),
                      ),
                      errorWidget: (context, url, error) => const ColoredBox(
                        color: Colors.black,
                        child: Center(
                          child: Icon(
                            Icons.broken_image_outlined,
                            color: Colors.white,
                            size: 48,
                          ),
                        ),
                      ),
                    )
                  : const ColoredBox(color: Colors.black),
            ),

            // ============================================================
            // LEFT / RIGHT TAP GESTURES FOR NAVIGATION
            // ============================================================
            Positioned.fill(
              child: Row(
                children: [
                  // Left 30%: Previous story
                  Expanded(
                    flex: 3,
                    child: GestureDetector(
                      behavior: HitTestBehavior.translucent,
                      onTap: _goToPreviousStoryItem,
                    ),
                  ),
                  // Right 70%: Skip / Next story
                  Expanded(
                    flex: 7,
                    child: GestureDetector(
                      behavior: HitTestBehavior.translucent,
                      onTap: _onStoryItemCompleted,
                    ),
                  ),
                ],
              ),
            ),

            // ============================================================
            // DARK GRADIENT OVERLAY
            // ============================================================
            Positioned.fill(
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withValues(alpha: 0.60),
                        Colors.transparent,
                        Colors.transparent,
                        Colors.black.withValues(alpha: 0.65),
                      ],
                      stops: const [0.0, 0.20, 0.75, 1.0],
                    ),
                  ),
                ),
              ),
            ),

            // ============================================================
            // TOP HEADER & SEGMENTED PROGRESS BARS
            // ============================================================
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Segmented Progress Bar
                    Row(
                      children: List.generate(_currentUser.items.length, (i) {
                        return Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 2.0),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: AnimatedBuilder(
                                animation: _animationController,
                                builder: (context, child) {
                                  double progress = 0.0;
                                  if (i < _currentStoryIndex) {
                                    progress = 1.0;
                                  } else if (i == _currentStoryIndex) {
                                    progress = _animationController.value;
                                  } else {
                                    progress = 0.0;
                                  }

                                  return LinearProgressIndicator(
                                    value: progress,
                                    minHeight: 3,
                                    backgroundColor:
                                        Colors.white.withValues(alpha: 0.30),
                                    valueColor: const AlwaysStoppedAnimation<Color>(
                                      AppColors.pink,
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                        );
                      }),
                    ),

                    const SizedBox(height: 12),

                    // User Info Header
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        CircleAvatar(
                          radius: 18,
                          backgroundColor: AppColors.surface,
                          backgroundImage:
                              CachedNetworkImageProvider(_currentUser.avatarUrl),
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                _currentUser.userName,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                _formatTimeAgo(_currentStoryItem.createdAt),
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                        ),

                        IconButton(
                          onPressed: _closeStory,
                          splashRadius: 24,
                          icon: const Icon(
                            Icons.close,
                            color: Colors.white,
                            size: 28,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // ============================================================
            // BOTTOM REPLY AREA
            // ============================================================
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Container(
                          height: 48,
                          alignment: Alignment.centerLeft,
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.25),
                              width: 1,
                            ),
                          ),
                          child: const Text(
                            'Send message...',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(30),
                          onTap: () {},
                          child: const Padding(
                            padding: EdgeInsets.all(8),
                            child: Icon(
                              Icons.favorite_border,
                              color: Colors.white,
                              size: 28,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
