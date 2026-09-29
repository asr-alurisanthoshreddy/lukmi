import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../stories/models/story_preview.dart';
import '../../../stories/presentation/screens/story_viewer_screen.dart';

class StoriesRail extends StatelessWidget {
  final List<StoryPreview> stories;
  final bool isLoading;

  const StoriesRail({
    super.key,
    required this.stories,
    this.isLoading = false,
  });

  static const double _railHeight = 112.0;
  static const double _horizontalPadding = 12.0;
  static const double _itemWidth = 78.0;
  static const double _itemSpacing = 10.0;

  static const double _storySize = 78.0;
  static const double _ringWidth = 2.5;
  static const double _avatarSize = 70.0;

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return SizedBox(
        height: _railHeight,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(
            horizontal: _horizontalPadding,
          ),
          itemCount: 6,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.only(
                right: _itemSpacing,
              ),
              child: SizedBox(
                width: _itemWidth,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: _storySize,
                      height: _storySize,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.surface,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      width: 58,
                      height: 10,
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      );
    }

    return SizedBox(
      height: _railHeight,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(
          horizontal: _horizontalPadding,
        ),
        itemCount: stories.length,
        itemBuilder: (context, index) {
          final story = stories[index];

          // First story represents the current user.
          final isCurrentUser = index == 0;

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => StoryViewerScreen(
                    stories: stories,
                    initialUserIndex: index,
                  ),
                ),
              );
            },
            child: Padding(
              padding: const EdgeInsets.only(
                right: _itemSpacing,
              ),
              child: SizedBox(
                width: _itemWidth,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        // Story ring + avatar (~78dp outer diameter)
                        Container(
                          width: _storySize,
                          height: _storySize,
                          padding: const EdgeInsets.all(
                            _ringWidth,
                          ),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: story.hasUnseenStory
                                  ? AppColors.storyUnseen
                                  : AppColors.storySeen,
                              width: _ringWidth,
                            ),
                          ),
                          child: ClipOval(
                            child: Container(
                              width: _avatarSize,
                              height: _avatarSize,
                              color: AppColors.surface,
                              child: CachedNetworkImage(
                                imageUrl: story.avatarUrl,
                                width: _avatarSize,
                                height: _avatarSize,
                                fit: BoxFit.cover,
                                placeholder: (context, url) {
                                  return Container(
                                    color: AppColors.surface,
                                  );
                                },
                                errorWidget: (
                                  context,
                                  url,
                                  error,
                                ) {
                                  return Container(
                                    color: AppColors.surface,
                                    child: const Icon(
                                      Icons.person,
                                      color: AppColors.mutedText,
                                      size: 36,
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                        ),

                        // Current user's add-story button
                        if (isCurrentUser)
                          Positioned(
                            right: 0,
                            bottom: 0,
                            child: Container(
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                color: AppColors.pink,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: AppColors.background,
                                  width: 2,
                                ),
                              ),
                              child: const Icon(
                                Icons.add,
                                color: Colors.white,
                                size: 14,
                              ),
                            ),
                          ),
                      ],
                    ),

                    const SizedBox(height: 6),

                    // Username
                    Text(
                      story.userName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 12.0,
                        color: AppColors.mutedText,
                        height: 1.1,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
