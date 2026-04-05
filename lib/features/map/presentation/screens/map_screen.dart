import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../viewmodels/map_view_model.dart';
import '../widgets/map_app_bar_title.dart';
import '../widgets/campus_focus_card.dart';
import '../widgets/live_route_preview_card.dart';
import '../widgets/map_hero_card.dart';
import '../widgets/map_satellite_canvas.dart';
import '../widgets/off_campus_handoff_card.dart';
import '../widgets/map_platform_notice_card.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({
    super.key,
    required this.isOffline,
    required this.onBackPressed,
    required this.onSimulateOfflinePressed,
    required this.onSimulateOnlinePressed,
    required this.onOpenPermissionPressed,
    required this.onStartRoutePressed,
  });

  final bool isOffline;
  final VoidCallback onBackPressed;
  final VoidCallback onSimulateOfflinePressed;
  final VoidCallback onSimulateOnlinePressed;
  final VoidCallback onOpenPermissionPressed;
  final VoidCallback onStartRoutePressed;

  @override
  Widget build(BuildContext context) {
    final viewModel = MapViewModel(isOffline: isOffline);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.forest,
        foregroundColor: Colors.white,
        titleSpacing: 0,
        title: MapAppBarTitle(
          title: viewModel.appBarTitle,
          subtitle: viewModel.appBarSubtitle,
        ),
        actions: [
          PopupMenuButton<String>(
            color: Colors.white,
            onSelected: (value) {
              switch (value) {
                case 'route':
                  onStartRoutePressed();
                  return;
                case 'permission':
                  onOpenPermissionPressed();
                  return;
                case 'offline':
                  onSimulateOfflinePressed();
                  return;
                case 'online':
                  onSimulateOnlinePressed();
                  return;
                case 'back':
                  onBackPressed();
                  return;
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'route',
                child: Text('Start demo route'),
              ),
              const PopupMenuItem(
                value: 'permission',
                child: Text('Open permission screen'),
              ),
              PopupMenuItem(
                value: isOffline ? 'online' : 'offline',
                child: Text(
                  isOffline ? 'Restore online' : 'Simulate offline',
                ),
              ),
              const PopupMenuItem(
                value: 'back',
                child: Text('Back to welcome'),
              ),
            ],
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                if (isOffline)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: viewModel.connectionBackground,
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(color: viewModel.connectionBorder),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          viewModel.connectionIcon,
                          color: viewModel.connectionAccent,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            viewModel.connectionLabel,
                            style: const TextStyle(
                              color: AppColors.ink,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                if (isOffline) const SizedBox(height: 20),
                MapSatelliteCanvas(
                  assetPath: viewModel.satelliteAssetPath,
                  searchHint: viewModel.searchHint,
                  quickFilters: viewModel.quickFilters,
                  featuredDestinations: viewModel.featuredDestinations,
                  onStartRoutePressed: onStartRoutePressed,
                ),
                const SizedBox(height: 20),
                MapHeroCard(
                  title: viewModel.heroTitle,
                  body: viewModel.heroBody,
                ),
                const SizedBox(height: 20),
                CampusFocusCard(
                  campusName: viewModel.campusTitle,
                  city: viewModel.cityLabel,
                  viewport: viewModel.viewport,
                  destinations: viewModel.destinations,
                ),
                const SizedBox(height: 20),
                OffCampusHandoffCard(
                  title: viewModel.offCampusHandoffTitle,
                  body: viewModel.offCampusHandoffBody,
                ),
                const SizedBox(height: 20),
                LiveRoutePreviewCard(
                  title: viewModel.liveRouteTitle,
                  body: viewModel.liveRouteBody,
                  points: viewModel.liveRoutePoints,
                ),
                const SizedBox(height: 20),
                MapPlatformNoticeCard(
                  title: viewModel.platformTitle,
                  body: viewModel.platformBody,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
