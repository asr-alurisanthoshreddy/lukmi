import 'package:flutter/material.dart';
import 'package:lukmi/core/theme/app_colors.dart';
import 'package:lukmi/features/profile/models/connected_channel.dart';

class ConnectedChannelsBar extends StatelessWidget {
  final List<ConnectedChannel> channels;
  final Function(ConnectedChannel)? onChannelTap;

  const ConnectedChannelsBar({
    super.key,
    required this.channels,
    this.onChannelTap,
  });

  IconData _getChannelIcon(ConnectedChannelType type) {
    switch (type) {
      case ConnectedChannelType.instagram:
        return Icons.camera_alt_outlined;
      case ConnectedChannelType.linkedin:
        return Icons.work_outline_rounded;
      case ConnectedChannelType.facebook:
        return Icons.facebook;
      case ConnectedChannelType.snapchat:
        return Icons.chat_bubble_outline_rounded;
      case ConnectedChannelType.twitter:
        return Icons.alternate_email_rounded;
      case ConnectedChannelType.youtube:
        return Icons.play_circle_outline;
      case ConnectedChannelType.tiktok:
        return Icons.music_note_outlined;
      case ConnectedChannelType.github:
        return Icons.code_rounded;
      case ConnectedChannelType.custom:
        return Icons.link_rounded;
    }
  }

  Color _getChannelColor(ConnectedChannelType type) {
    switch (type) {
      case ConnectedChannelType.instagram:
        return const Color(0xFFE1306C);
      case ConnectedChannelType.linkedin:
        return const Color(0xFF0077B5);
      case ConnectedChannelType.facebook:
        return const Color(0xFF1877F2);
      case ConnectedChannelType.snapchat:
        return const Color(0xFFFFFC00);
      default:
        return AppColors.pink;
    }
  }

  void _showMoreChannelsSheet(
    BuildContext context,
    List<ConnectedChannel> hiddenChannels,
  ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Drag handle
              Center(
                child: Container(
                  width: 36,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),

              const Text(
                'Connected Apps',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 16),

              Flexible(
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: hiddenChannels.length,
                  separatorBuilder: (context, index) =>
                      const Divider(color: Colors.white10, height: 1),
                  itemBuilder: (context, index) {
                    final channel = hiddenChannels[index];
                    final iconColor = _getChannelColor(channel.channelType);

                    return ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      leading: _buildLogoBadge(channel, size: 40),
                      title: Text(
                        channel.displayName,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      subtitle: channel.username.isNotEmpty
                          ? Text(
                              '@${channel.username}',
                              style: const TextStyle(
                                color: AppColors.mutedText,
                                fontSize: 13,
                              ),
                            )
                          : null,
                      trailing: const Icon(
                        Icons.open_in_new,
                        color: AppColors.mutedText,
                        size: 18,
                      ),
                      onTap: () {
                        Navigator.pop(context);
                        onChannelTap?.call(channel);
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildLogoBadge(ConnectedChannel channel, {double size = 42}) {
    final iconColor = _getChannelColor(channel.channelType);
    final isSnapchat = channel.channelType == ConnectedChannelType.snapchat;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: isSnapchat ? const Color(0xFFFFFC00) : AppColors.surface,
        borderRadius: BorderRadius.circular(size * 0.32),
        border: Border.all(
          color: isSnapchat ? Colors.black12 : Colors.white.withValues(alpha: 0.12),
        ),
      ),
      child: Center(
        child: Icon(
          _getChannelIcon(channel.channelType),
          size: size * 0.5,
          color: isSnapchat ? Colors.black : iconColor,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final activeChannels = channels.where((c) => c.isConnected).toList();

    if (activeChannels.isEmpty) {
      return const SizedBox.shrink();
    }

    const double logoItemWidth = 42.0;
    const double itemMargin = 8.0;
    const double totalItemWidth = logoItemWidth + itemMargin;

    return LayoutBuilder(
      builder: (context, constraints) {
        final double maxWidth = constraints.maxWidth;
        final int maxLogosThatFit = (maxWidth / totalItemWidth).floor();

        List<ConnectedChannel> visibleChannels;
        List<ConnectedChannel> hiddenChannels = [];

        if (activeChannels.length <= maxLogosThatFit) {
          visibleChannels = activeChannels;
        } else {
          final int visibleCount = (maxLogosThatFit - 1).clamp(1, activeChannels.length);
          visibleChannels = activeChannels.take(visibleCount).toList();
          hiddenChannels = activeChannels.skip(visibleCount).toList();
        }

        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ...visibleChannels.map((channel) {
              return Padding(
                padding: const EdgeInsets.only(right: itemMargin),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () => onChannelTap?.call(channel),
                    borderRadius: BorderRadius.circular(14),
                    child: _buildLogoBadge(channel, size: logoItemWidth),
                  ),
                ),
              );
            }),

            // Render "+ More" button if hidden channels exist
            if (hiddenChannels.isNotEmpty)
              Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () => _showMoreChannelsSheet(context, hiddenChannels),
                  borderRadius: BorderRadius.circular(14),
                  child: Container(
                    width: logoItemWidth,
                    height: logoItemWidth,
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(logoItemWidth * 0.32),
                      border: Border.all(
                        color: AppColors.pink.withValues(alpha: 0.4),
                      ),
                    ),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.add,
                            size: 16,
                            color: AppColors.pink,
                          ),
                          Text(
                            '+${hiddenChannels.length}',
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: AppColors.pink,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
