import 'package:flutter/material.dart';

import '../viewmodels/map_view_model.dart';
import '../widgets/map_connection_banner.dart';
import '../widgets/campus_focus_card.dart';
import '../widgets/live_route_preview_card.dart';
import '../widgets/map_foundation_steps_card.dart';
import '../widgets/map_hero_card.dart';
import '../widgets/off_campus_handoff_card.dart';
import '../widgets/map_platform_notice_card.dart';
import '../widgets/map_testing_controls_card.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({
    super.key,
    required this.isOffline,
    required this.onBackPressed,
    required this.onSimulateOfflinePressed,
    required this.onSimulateOnlinePressed,
    required this.onOpenPermissionPressed,
  });

  final bool isOffline;
  final VoidCallback onBackPressed;
  final VoidCallback onSimulateOfflinePressed;
  final VoidCallback onSimulateOnlinePressed;
  final VoidCallback onOpenPermissionPressed;

  @override
  Widget build(BuildContext context) {
    final viewModel = MapViewModel(isOffline: isOffline);

    return Scaffold(
      appBar: AppBar(
        title: Text(viewModel.appBarTitle),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                MapConnectionBanner(
                  label: viewModel.connectionLabel,
                  icon: viewModel.connectionIcon,
                  accent: viewModel.connectionAccent,
                  background: viewModel.connectionBackground,
                  border: viewModel.connectionBorder,
                ),
                const SizedBox(height: 20),
                MapHeroCard(
                  title: viewModel.heroTitle,
                  body: viewModel.heroBody,
                ),
                const SizedBox(height: 20),
                MapPlatformNoticeCard(
                  title: viewModel.platformTitle,
                  body: viewModel.platformBody,
                ),
                const SizedBox(height: 20),
                CampusFocusCard(
                  campusName: viewModel.campusTitle,
                  city: viewModel.cityLabel,
                  viewport: viewModel.viewport,
                  destinations: viewModel.destinations,
                ),
                const SizedBox(height: 20),
                MapFoundationStepsCard(
                  steps: viewModel.steps,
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
                MapTestingControlsCard(
                  isOffline: isOffline,
                  supportingText: viewModel.testingBody,
                  onSimulateOfflinePressed: onSimulateOfflinePressed,
                  onSimulateOnlinePressed: onSimulateOnlinePressed,
                  onOpenPermissionPressed: onOpenPermissionPressed,
                  onBackPressed: onBackPressed,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
