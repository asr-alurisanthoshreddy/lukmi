import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lukmi/core/theme/app_colors.dart';
import 'package:lukmi/features/profile/models/connected_channel.dart';
import 'package:lukmi/features/profile/presentation/providers/profile_provider.dart';

class ChannelPickerScreen extends ConsumerStatefulWidget {
  final ConnectedChannel? existingChannel;

  const ChannelPickerScreen({
    super.key,
    this.existingChannel,
  });

  static Future<ConnectedChannel?> open(
    BuildContext context, {
    ConnectedChannel? existingChannel,
  }) {
    return Navigator.push<ConnectedChannel>(
      context,
      MaterialPageRoute(
        builder: (context) => ChannelPickerScreen(existingChannel: existingChannel),
      ),
    );
  }

  @override
  ConsumerState<ChannelPickerScreen> createState() => _ChannelPickerScreenState();
}

class _ChannelPickerScreenState extends ConsumerState<ChannelPickerScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<ConnectedChannel> _availableChannels = [];
  List<ConnectedChannel> _filteredChannels = [];
  bool _isLoading = true;

  ConnectedChannel? _selectedChannel;
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _urlController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _loadAvailableChannels();
  }

  Future<void> _loadAvailableChannels() async {
    final repo = ref.read(channelRepositoryProvider);
    final channels = await repo.getAvailableChannels();
    if (mounted) {
      setState(() {
        _availableChannels = channels;
        _filteredChannels = channels;
        _isLoading = false;

        if (widget.existingChannel != null) {
          _selectedChannel = widget.existingChannel;
          _usernameController.text = widget.existingChannel!.username;
          _urlController.text = widget.existingChannel!.profileUrl;
        }
      });
    }
  }

  void _filterChannels(String query) {
    final q = query.trim().toLowerCase();
    setState(() {
      if (q.isEmpty) {
        _filteredChannels = _availableChannels;
      } else {
        _filteredChannels = _availableChannels
            .where((c) => c.displayName.toLowerCase().contains(q))
            .toList();
      }
    });
  }

  void _selectChannel(ConnectedChannel channel) {
    setState(() {
      _selectedChannel = channel;
      if (_urlController.text.isEmpty) {
        _urlController.text = channel.channelType.defaultBaseUrl;
      }
    });
  }

  void _onUsernameChanged(String val) {
    if (_selectedChannel != null) {
      final baseUrl = _selectedChannel!.channelType.defaultBaseUrl;
      _urlController.text = '$baseUrl${val.trim()}';
    }
  }

  void _connectChannel() {
    if (_formKey.currentState?.validate() ?? false) {
      final username = _usernameController.text.trim();
      final profileUrl = _urlController.text.trim();

      final channel = ConnectedChannel(
        id: _selectedChannel?.id ?? 'conn_${DateTime.now().millisecondsSinceEpoch}',
        channelType: _selectedChannel!.channelType,
        displayName: _selectedChannel!.displayName,
        username: username,
        profileUrl: profileUrl,
        isConnected: true,
      );

      Navigator.pop(context, channel);
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    _usernameController.dispose();
    _urlController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.primaryText),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          _selectedChannel != null
              ? 'Connect ${_selectedChannel!.displayName}'
              : 'Connect a Channel',
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.primaryText,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: _selectedChannel == null
              ? _buildChannelSelectionView()
              : _buildConnectionFormView(),
        ),
      ),
    );
  }

  Widget _buildChannelSelectionView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Search bar
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.white10),
          ),
          child: TextField(
            controller: _searchController,
            onChanged: _filterChannels,
            style: const TextStyle(color: Colors.white, fontSize: 14),
            decoration: const InputDecoration(
              icon: Icon(Icons.search, color: AppColors.mutedText, size: 20),
              hintText: 'Search channels...',
              hintStyle: TextStyle(color: AppColors.mutedText, fontSize: 14),
              border: InputBorder.none,
            ),
          ),
        ),

        const SizedBox(height: 20),

        const Text(
          'Supported Apps',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: AppColors.mutedText,
          ),
        ),

        const SizedBox(height: 12),

        Expanded(
          child: _isLoading
              ? const Center(child: CircularProgressIndicator(color: AppColors.pink))
              : _filteredChannels.isEmpty
                  ? const Center(
                      child: Text(
                        'No matching channels found',
                        style: TextStyle(color: AppColors.mutedText),
                      ),
                    )
                  : ListView.separated(
                      itemCount: _filteredChannels.length,
                      separatorBuilder: (context, index) =>
                          const Divider(color: Colors.white10, height: 1),
                      itemBuilder: (context, index) {
                        final channel = _filteredChannels[index];
                        return ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 4,
                          ),
                          leading: CircleAvatar(
                            backgroundColor: AppColors.surface,
                            child: Icon(
                              _getChannelIcon(channel.channelType),
                              color: AppColors.pink,
                            ),
                          ),
                          title: Text(
                            channel.displayName,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          subtitle: Text(
                            channel.channelType.defaultBaseUrl,
                            style: const TextStyle(
                              color: AppColors.mutedText,
                              fontSize: 12,
                            ),
                          ),
                          trailing: const Icon(
                            Icons.chevron_right,
                            color: AppColors.mutedText,
                          ),
                          onTap: () => _selectChannel(channel),
                        );
                      },
                    ),
        ),
      ],
    );
  }

  Widget _buildConnectionFormView() {
    return SingleChildScrollView(
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 24,
                  backgroundColor: AppColors.surface,
                  child: Icon(
                    _getChannelIcon(_selectedChannel!.channelType),
                    color: AppColors.pink,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 14),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _selectedChannel!.displayName,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const Text(
                      'Enter your profile credentials below',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.mutedText,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                TextButton(
                  onPressed: () {
                    setState(() {
                      _selectedChannel = null;
                    });
                  },
                  child: const Text('Change'),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Username field
            const Text(
              'Username',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Colors.white70,
              ),
            ),
            const SizedBox(height: 6),
            TextFormField(
              controller: _usernameController,
              onChanged: _onUsernameChanged,
              style: const TextStyle(color: Colors.white, fontSize: 14),
              decoration: InputDecoration(
                hintText: 'Enter username',
                hintStyle: const TextStyle(color: AppColors.mutedText),
                filled: true,
                fillColor: AppColors.surface,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              validator: (val) {
                if (val == null || val.trim().isEmpty) {
                  return 'Please enter a username';
                }
                return null;
              },
            ),

            const SizedBox(height: 16),

            // Profile Link field
            const Text(
              'Profile Link',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Colors.white70,
              ),
            ),
            const SizedBox(height: 6),
            TextFormField(
              controller: _urlController,
              style: const TextStyle(color: Colors.white, fontSize: 14),
              decoration: InputDecoration(
                hintText: 'Enter profile link',
                hintStyle: const TextStyle(color: AppColors.mutedText),
                filled: true,
                fillColor: AppColors.surface,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              validator: (val) {
                if (val == null || val.trim().isEmpty) {
                  return 'Please enter profile link';
                }
                final uri = Uri.tryParse(val.trim());
                if (uri == null || !uri.hasScheme) {
                  return 'Please enter a valid URL (e.g. https://...)';
                }
                return null;
              },
            ),

            const SizedBox(height: 32),

            // Connect button
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: _connectChannel,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.pink,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  'Connect Channel',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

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
      default:
        return Icons.link_rounded;
    }
  }
}
