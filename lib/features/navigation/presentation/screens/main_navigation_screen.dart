import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lukmi/features/chat/presentation/screens/chat_list_screen.dart';
import 'package:lukmi/features/discovery/presentation/screens/discover_screen.dart';
import 'package:lukmi/features/home/presentation/providers/home_provider.dart';
import 'package:lukmi/features/home/presentation/screens/home_screen.dart';
import 'package:lukmi/features/home/presentation/widgets/home_bottom_nav.dart';
import 'package:lukmi/features/map/presentation/screens/map_screen.dart';
import 'package:lukmi/features/profile/presentation/providers/profile_provider.dart';
import 'package:lukmi/features/profile/presentation/screens/profile_screen.dart';

class MainNavigationScreen extends ConsumerStatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  ConsumerState<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends ConsumerState<MainNavigationScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final profileState = ref.watch(profileProvider);
    final avatarUrl = profileState.user?.avatarUrl;

    return Scaffold(
      body: Stack(
        children: [
          IndexedStack(
            index: _currentIndex,
            children: const [
              HomeScreen(showBottomNav: false),
              DiscoverScreen(),
              MapScreen(),
              ChatListScreen(),
              ProfileScreen(),
            ],
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: HomeBottomNav(
              selectedIndex: _currentIndex,
              onTabSelected: (index) {
                if (index == 0) {
                  if (_currentIndex == 0) {
                    ref.read(homeTabReselectProvider.notifier).state++;
                  } else {
                    setState(() {
                      _currentIndex = 0;
                    });
                    ref.read(homeTabReselectProvider.notifier).state++;
                  }
                } else {
                  setState(() {
                    _currentIndex = index;
                  });
                }
              },
              avatarUrl: avatarUrl,
            ),
          ),
        ],
      ),
    );
  }
}
