import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:lukmi/core/theme/app_colors.dart';
import 'package:lukmi/features/chat/presentation/screens/chat_list_screen.dart';
import 'package:lukmi/features/map/data/mock/map_mock_data.dart';
import 'package:lukmi/features/map/presentation/providers/map_provider.dart';
import 'package:lukmi/features/map/presentation/widgets/map_user_preview.dart';
import 'package:lukmi/features/profile/presentation/screens/profile_screen.dart';

class MapScreen extends ConsumerStatefulWidget {
  const MapScreen({super.key});

  @override
  ConsumerState<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends ConsumerState<MapScreen> {
  GoogleMapController? _mapController;

  static const CameraPosition _initialCameraPosition = CameraPosition(
    target: LatLng(MapMockData.centerLatitude, MapMockData.centerLongitude),
    zoom: 13.5,
  );

  @override
  void dispose() {
    _mapController?.dispose();
    super.dispose();
  }

  void _recenterMap() {
    _mapController?.animateCamera(
      CameraUpdate.newCameraPosition(_initialCameraPosition),
    );
  }

  @override
  Widget build(BuildContext context) {
    final mapState = ref.watch(mapProvider);
    final mapNotifier = ref.read(mapProvider.notifier);

    final Set<Marker> markers = mapState.users.map((user) {
      final isSelected = mapState.selectedUser?.userId == user.userId;

      return Marker(
        markerId: MarkerId(user.userId),
        position: LatLng(user.latitude, user.longitude),
        icon: isSelected
            ? BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRose)
            : BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueViolet),
        infoWindow: InfoWindow(
          title: '${user.userName}, ${user.age}',
          snippet: user.location,
        ),
        onTap: () {
          mapNotifier.selectUser(user);
        },
      );
    }).toSet();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // ============================================================
          // GOOGLE MAP WIDGET
          // ============================================================
          GoogleMap(
            initialCameraPosition: _initialCameraPosition,
            markers: markers,
            onMapCreated: (controller) {
              _mapController = controller;
            },
            onTap: (_) {
              mapNotifier.clearSelectedUser();
            },
            zoomControlsEnabled: false,
            myLocationButtonEnabled: false,
            compassEnabled: true,
            mapToolbarEnabled: false,
          ),

          // ============================================================
          // TOP SEARCH / TITLE OVERLAY
          // ============================================================
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: AppColors.background.withValues(alpha: 0.90),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    )
                  ],
                ),
                child: Row(
                  children: [
                    const Icon(Icons.explore, color: AppColors.pink, size: 22),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Nearby Creators (${mapState.users.length})',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryText,
                        ),
                      ),
                    ),
                    if (mapState.isLoading)
                      const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppColors.pink,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),

          // ============================================================
          // RECENTER FLOATING BUTTON
          // ============================================================
          Positioned(
            right: 16,
            bottom: mapState.selectedUser != null ? 220 : 100,
            child: FloatingActionButton.small(
              heroTag: 'recenter_map_fab',
              onPressed: _recenterMap,
              backgroundColor: AppColors.surface,
              foregroundColor: AppColors.pink,
              elevation: 4,
              child: const Icon(Icons.my_location),
            ),
          ),

          // ============================================================
          // SELECTED USER BOTTOM PREVIEW CARD
          // ============================================================
          if (mapState.selectedUser != null)
            Positioned(
              left: 0,
              right: 0,
              bottom: 80,
              child: MapUserPreview(
                user: mapState.selectedUser!,
                onClose: () => mapNotifier.clearSelectedUser(),
                onMessage: () {
                  mapNotifier.clearSelectedUser();
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ChatListScreen(),
                    ),
                  );
                },
                onViewProfile: () {
                  mapNotifier.clearSelectedUser();
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ProfileScreen(),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}
