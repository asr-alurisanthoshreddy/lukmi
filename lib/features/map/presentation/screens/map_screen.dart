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
          // RECENTER FLOATING BUTTON (Google Maps Blue Dot)
          // ============================================================
          Positioned(
            right: 16,
            bottom: mapState.selectedUser != null ? 220 : 100,
            child: FloatingActionButton.small(
              heroTag: 'recenter_map_fab',
              onPressed: _recenterMap,
              backgroundColor: AppColors.surface,
              foregroundColor: const Color(0xFF4285F4), // Google Maps Blue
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
