import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lukmi/core/theme/app_colors.dart';
import 'package:lukmi/features/profile/models/connected_channel.dart';
import 'package:lukmi/features/profile/models/interest.dart';
import 'package:lukmi/features/profile/models/user_profile.dart';
import 'package:lukmi/features/profile/presentation/providers/profile_provider.dart';
import 'package:lukmi/features/profile/presentation/screens/channel_picker_screen.dart';

class EditProfileScreen extends ConsumerStatefulWidget {
  const EditProfileScreen({super.key});

  static Future<void> open(BuildContext context) {
    return Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const EditProfileScreen(),
      ),
    );
  }

  @override
  ConsumerState<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends ConsumerState<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _nameController;
  late TextEditingController _usernameController;
  late TextEditingController _bioController;
  late TextEditingController _avatarUrlController;
  final TextEditingController _interestSearchController = TextEditingController();

  late List<Interest> _selectedInterests;
  late List<ConnectedChannel> _connectedChannels;
  String _avatarUrl = '';

  List<Interest> _searchResults = [];
  bool _isSearchingInterests = false;
  String _interestSearchQuery = '';

  @override
  void initState() {
    super.initState();
    final user = ref.read(profileProvider).user;

    _nameController = TextEditingController(text: user?.name ?? '');
    _usernameController = TextEditingController(text: user?.username ?? '');
    _bioController = TextEditingController(text: user?.bio ?? '');
    _avatarUrlController = TextEditingController(text: user?.avatarUrl ?? '');
    _avatarUrl = user?.avatarUrl ?? '';

    _selectedInterests = List.from(user?.interests ?? []);
    _connectedChannels = List.from(user?.connectedChannels ?? []);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _usernameController.dispose();
    _bioController.dispose();
    _avatarUrlController.dispose();
    _interestSearchController.dispose();
    super.dispose();
  }

  Future<void> _searchInterests(String query) async {
    setState(() {
      _interestSearchQuery = query.trim();
      _isSearchingInterests = true;
    });

    final repo = ref.read(interestRepositoryProvider);
    final results = await repo.searchInterests(query);

    if (mounted) {
      setState(() {
        _searchResults = results;
        _isSearchingInterests = false;
      });
    }
  }

  void _addInterest(Interest interest) {
    if (!_selectedInterests.contains(interest)) {
      setState(() {
        _selectedInterests.add(interest);
        _interestSearchController.clear();
        _interestSearchQuery = '';
        _searchResults = [];
      });
    }
  }

  void _removeInterest(Interest interest) {
    setState(() {
      _selectedInterests.remove(interest);
    });
  }

  Future<void> _createCustomInterest(String name) async {
    final notifier = ref.read(profileProvider.notifier);
    final customInterest = await notifier.createCustomInterest(name);

    if (mounted) {
      _addInterest(customInterest);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Created interest "${customInterest.name}"'),
          backgroundColor: AppColors.pink,
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  void _showCreateInterestDialog(String initialName) {
    final controller = TextEditingController(text: initialName);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: const Text(
          'Create Interest',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Interest name:',
              style: TextStyle(color: AppColors.mutedText, fontSize: 13),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: controller,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                filled: true,
                fillColor: AppColors.background,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: AppColors.mutedText)),
          ),
          ElevatedButton(
            onPressed: () {
              final name = controller.text.trim();
              if (name.isNotEmpty) {
                Navigator.pop(context);
                _createCustomInterest(name);
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.pink),
            child: const Text('Create'),
          ),
        ],
      ),
    );
  }

  Future<void> _openChannelPicker({ConnectedChannel? existingChannel}) async {
    final channel = await ChannelPickerScreen.open(
      context,
      existingChannel: existingChannel,
    );

    if (channel != null && mounted) {
      setState(() {
        final index = _connectedChannels.indexWhere((c) => c.id == channel.id);
        if (index >= 0) {
          _connectedChannels[index] = channel;
        } else {
          _connectedChannels.add(channel);
        }
      });
    }
  }

  void _removeChannel(String channelId) {
    setState(() {
      _connectedChannels.removeWhere((c) => c.id == channelId);
    });
  }

  void _showChangeAvatarDialog() {
    final presets = [
      'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=300&q=80',
      'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=300&q=80',
      'https://images.unsplash.com/photo-1517841905240-472988babdf9?auto=format&fit=crop&w=300&q=80',
      'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?auto=format&fit=crop&w=300&q=80',
      'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?auto=format&fit=crop&w=300&q=80',
    ];

    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Select Profile Picture',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 70,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: presets.length,
                separatorBuilder: (context, index) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _avatarUrl = presets[index];
                        _avatarUrlController.text = presets[index];
                      });
                      Navigator.pop(context);
                    },
                    child: CircleAvatar(
                      radius: 30,
                      backgroundImage: CachedNetworkImageProvider(presets[index]),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _avatarUrlController,
              style: const TextStyle(color: Colors.white, fontSize: 13),
              decoration: InputDecoration(
                hintText: 'Or enter custom image URL...',
                hintStyle: const TextStyle(color: AppColors.mutedText),
                filled: true,
                fillColor: AppColors.background,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  final text = _avatarUrlController.text.trim();
                  if (text.isNotEmpty) {
                    setState(() {
                      _avatarUrl = text;
                    });
                  }
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.pink),
                child: const Text('Apply'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _saveProfile() async {
    if (!_formKey.currentState!.validate()) return;

    final currentUser = ref.read(profileProvider).user;
    if (currentUser == null) return;

    final updatedUser = currentUser.copyWith(
      name: _nameController.text.trim(),
      username: _usernameController.text.trim().replaceAll('@', ''),
      bio: _bioController.text.trim(),
      avatarUrl: _avatarUrl,
      interests: _selectedInterests,
      connectedChannels: _connectedChannels,
    );

    final success =
        await ref.read(profileProvider.notifier).saveProfile(updatedUser);

    if (success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Profile updated successfully!'),
          backgroundColor: AppColors.pink,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isSaving = ref.watch(profileProvider).isSaving;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: AppColors.primaryText),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Edit Profile',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.primaryText,
          ),
        ),
        actions: [
          TextButton(
            onPressed: isSaving ? null : _saveProfile,
            child: isSaving
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: AppColors.pink,
                    ),
                  )
                : const Text(
                    'Save',
                    style: TextStyle(
                      color: AppColors.pink,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
          ),
        ],
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ============================================================
                // AVATAR EDIT SECTION
                // ============================================================
                Center(
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(3),
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: AppColors.primaryGradient,
                        ),
                        child: CircleAvatar(
                          radius: 44,
                          backgroundColor: AppColors.surface,
                          backgroundImage: CachedNetworkImageProvider(_avatarUrl),
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextButton(
                        onPressed: _showChangeAvatarDialog,
                        child: const Text(
                          'Change Profile Photo',
                          style: TextStyle(
                            color: AppColors.pink,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // ============================================================
                // DISPLAY NAME FIELD
                // ============================================================
                const Text(
                  'Display Name',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 6),
                TextFormField(
                  controller: _nameController,
                  style: const TextStyle(color: Colors.white, fontSize: 14),
                  decoration: InputDecoration(
                    hintText: 'Enter your display name',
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
                      return 'Display name cannot be empty';
                    }
                    if (val.trim().length < 2) {
                      return 'Name is too short (min 2 characters)';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 16),

                // ============================================================
                // USERNAME FIELD
                // ============================================================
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
                  style: const TextStyle(color: Colors.white, fontSize: 14),
                  decoration: InputDecoration(
                    prefixText: '@',
                    prefixStyle: const TextStyle(color: AppColors.pink, fontSize: 14),
                    hintText: 'username',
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
                      return 'Username cannot be empty';
                    }
                    final clean = val.trim().replaceAll('@', '');
                    if (clean.contains(' ')) {
                      return 'Username cannot contain spaces';
                    }
                    final validRegex = RegExp(r'^[a-zA-Z0-9_]+$');
                    if (!validRegex.hasMatch(clean)) {
                      return 'Only letters, numbers, and underscores allowed';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 16),

                // ============================================================
                // BIO FIELD
                // ============================================================
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Bio',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Colors.white70,
                      ),
                    ),
                    ValueListenableBuilder<TextEditingValue>(
                      valueListenable: _bioController,
                      builder: (context, value, child) {
                        return Text(
                          '${value.text.length} / 150',
                          style: TextStyle(
                            fontSize: 11,
                            color: value.text.length > 150
                                ? Colors.redAccent
                                : AppColors.mutedText,
                          ),
                        );
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                TextFormField(
                  controller: _bioController,
                  maxLines: 3,
                  style: const TextStyle(color: Colors.white, fontSize: 14),
                  decoration: InputDecoration(
                    hintText: 'Tell people about yourself...',
                    hintStyle: const TextStyle(color: AppColors.mutedText),
                    filled: true,
                    fillColor: AppColors.surface,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  validator: (val) {
                    if (val != null && val.length > 150) {
                      return 'Bio exceeds maximum 150 characters';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 24),

                // ============================================================
                // CONNECTED APPS SECTION
                // ============================================================
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Connected Apps',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () => _openChannelPicker(),
                      icon: const Icon(Icons.add, size: 16, color: AppColors.pink),
                      label: const Text(
                        'Connect App +',
                        style: TextStyle(color: AppColors.pink, fontSize: 13),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                if (_connectedChannels.isEmpty)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'No connected apps yet. Tap "Connect App +" to connect social profiles.',
                      style: TextStyle(color: AppColors.mutedText, fontSize: 13),
                    ),
                  )
                else
                  Column(
                    children: _connectedChannels.map((channel) {
                      return Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.white10),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.link, color: AppColors.pink, size: 20),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    channel.displayName,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13,
                                    ),
                                  ),
                                  Text(
                                    '@${channel.username}',
                                    style: const TextStyle(
                                      color: AppColors.mutedText,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.edit, color: AppColors.mutedText, size: 18),
                              onPressed: () => _openChannelPicker(existingChannel: channel),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete_outline, color: Colors.redAccent, size: 18),
                              onPressed: () => _removeChannel(channel.id),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),

                const SizedBox(height: 24),

                // ============================================================
                // INTERESTS SECTION
                // ============================================================
                const Text(
                  'Interests',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),

                // Selected interests chips
                if (_selectedInterests.isNotEmpty)
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _selectedInterests.map((interest) {
                      return Chip(
                        label: Text(interest.name),
                        labelStyle: const TextStyle(color: Colors.white, fontSize: 12),
                        backgroundColor: AppColors.surface,
                        deleteIcon: const Icon(Icons.close, size: 14, color: AppColors.mutedText),
                        onDeleted: () => _removeInterest(interest),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                          side: const BorderSide(color: Colors.white10),
                        ),
                      );
                    }).toList(),
                  )
                else
                  const Text(
                    'No interests selected yet.',
                    style: TextStyle(color: AppColors.mutedText, fontSize: 13),
                  ),

                const SizedBox(height: 12),

                // Search interests field
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.white10),
                  ),
                  child: TextField(
                    controller: _interestSearchController,
                    onChanged: _searchInterests,
                    style: const TextStyle(color: Colors.white, fontSize: 14),
                    decoration: const InputDecoration(
                      icon: Icon(Icons.search, color: AppColors.mutedText, size: 18),
                      hintText: 'Search interests...',
                      hintStyle: TextStyle(color: AppColors.mutedText, fontSize: 13),
                      border: InputBorder.none,
                    ),
                  ),
                ),

                // Search Results or Custom Interest Creation Option
                if (_interestSearchQuery.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        if (_isSearchingInterests)
                          const Padding(
                            padding: EdgeInsets.all(12.0),
                            child: Center(
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: AppColors.pink,
                              ),
                            ),
                          )
                        else if (_searchResults.isNotEmpty)
                          ..._searchResults.map((interest) {
                            final isAdded = _selectedInterests.contains(interest);
                            return ListTile(
                              dense: true,
                              title: Text(
                                interest.name,
                                style: const TextStyle(color: Colors.white, fontSize: 13),
                              ),
                              subtitle: Text(
                                interest.category,
                                style: const TextStyle(color: AppColors.mutedText, fontSize: 11),
                              ),
                              trailing: isAdded
                                  ? const Icon(Icons.check, color: AppColors.pink, size: 18)
                                  : const Icon(Icons.add, color: AppColors.mutedText, size: 18),
                              onTap: isAdded ? null : () => _addInterest(interest),
                            );
                          })
                        else
                          Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Row(
                              children: [
                                const Expanded(
                                  child: Text(
                                    "Can't find it?",
                                    style: TextStyle(color: AppColors.mutedText, fontSize: 13),
                                  ),
                                ),
                                TextButton(
                                  onPressed: () =>
                                      _showCreateInterestDialog(_interestSearchQuery),
                                  child: Text(
                                    'Create "$_interestSearchQuery"',
                                    style: const TextStyle(
                                      color: AppColors.pink,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                ],

                const SizedBox(height: 36),

                // Bottom Save Button
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: isSaving ? null : _saveProfile,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.pink,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      'Save Changes',
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
